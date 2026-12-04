#!/usr/bin/env bash
# Vega Homes reel: hook -> property clips -> short outro -> end card.
# Usage: ./render.sh            (uses the placeholder card if property/ is empty)
# Put property clips in vega-reel/property/ (any .mov/.mp4); each is trimmed to PROP_LEN seconds.
set -euo pipefail
cd "$(dirname "$0")"
SFX=../assets/sfx
O=overlays
T=out/tmp; mkdir -p "$T" out property
PROP_LEN=${PROP_LEN:-2.5}     # seconds per property clip
PLACE_LEN=${PLACE_LEN:-15}   # placeholder length when property/ is empty
OUT_START=5.9; OUT_END=14.0  # outro = last part of take 12022, cut at his pause

V="-c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30"
A="-c:a aac -b:a 192k -ar 48000 -ac 2"
GRADE="eq=contrast=1.06:saturation=1.08:gamma=0.98,colorbalance=rs=0.03:gs=0.0:bs=-0.03:rm=0.02:bm=-0.02"
VOICE="highpass=f=80,acompressor=threshold=-20dB:ratio=3:attack=10:release=200,loudnorm=I=-14:TP=-1.5:LRA=9"

# 1. Hook (12023): title card 0.3-4.6 s, logo bug throughout
ffmpeg -v error -y -i src/hook-12023.mov -loop 1 -i $O/hook.png -loop 1 -i $O/bug.png -filter_complex "
[0:v]scale=1080:1920,setsar=1,$GRADE[b];
[1:v]format=rgba,fade=in:st=0.3:d=0.5:alpha=1,fade=out:st=4.2:d=0.5:alpha=1[h];
[2:v]format=rgba,colorchannelmixer=aa=0.9[g];
[b][h]overlay=0:0:shortest=1[bh];[bh][g]overlay=0:0:shortest=1,fade=in:st=0:d=0.25[v];
[0:a]$VOICE[a]" -map "[v]" -map "[a]" $V $A "$T/1-hook.mp4"

# 2. Property section
shopt -s nullglob nocaseglob
CLIPS=(property/*.mov property/*.mp4)
if [ ${#CLIPS[@]} -eq 0 ]; then
  ffmpeg -v error -y -loop 1 -t $PLACE_LEN -i $O/place.png -stream_loop -1 -i $SFX/ambient_pad.wav -i $SFX/whoosh.wav -filter_complex "
  [0:v]scale=1188:2112,zoompan=z='1+0.0002*on':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=$((PLACE_LEN*30)):s=1080x1920:fps=30,setsar=1[v];
  [1:a]atrim=0:$PLACE_LEN,volume=0.5,afade=in:d=0.4,afade=out:st=$(echo "$PLACE_LEN-0.6"|bc):d=0.6[p];[2:a]volume=0.8[w];
  [p][w]amix=inputs=2:duration=first:normalize=0[a]" -map "[v]" -map "[a]" -t $PLACE_LEN $V $A "$T/2-property.mp4"
else
  i=0; LIST=""
  for c in "${CLIPS[@]}"; do
    ffmpeg -v error -y -ss 0.5 -t $PROP_LEN -i "$c" -f lavfi -t $PROP_LEN -i anullsrc=r=48000:cl=stereo -filter_complex "
    [0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,$GRADE,fps=30[v]" \
      -map "[v]" -map 1:a $V $A "$T/p$i.mp4"
    LIST+="file 'p$i.mp4'"$'\n'; i=$((i+1))
  done
  printf "%s" "$LIST" > "$T/plist.txt"
  ffmpeg -v error -y -f concat -safe 0 -i "$T/plist.txt" -c copy "$T/p-joined.mp4"
  D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$T/p-joined.mp4")
  ffmpeg -v error -y -i "$T/p-joined.mp4" -i $SFX/ambient_pad.wav -i $SFX/whoosh.wav -filter_complex "
  [1:a]aloop=loop=-1:size=2e9,atrim=0:$D,volume=0.5,afade=in:d=0.4,afade=out:st=$(echo "$D-0.6"|bc):d=0.6[p];[2:a]volume=0.8[w];
  [p][w]amix=inputs=2:duration=first:normalize=0[a]" -map 0:v -map "[a]" -c:v copy $A "$T/2-property.mp4"
fi

# 3. Outro: take 12022 from OUT_START to OUT_END, "Book a private viewing" lower third from 3 s
OL=$(echo "$OUT_END-$OUT_START"|bc)
ffmpeg -v error -y -ss $OUT_START -t $OL -i src/outro2-12022.mov -loop 1 -i $O/lower.png -loop 1 -i $O/bug.png -filter_complex "
[0:v]scale=1080:1920,setsar=1,$GRADE[b];
[1:v]format=rgba,fade=in:st=3.0:d=0.5:alpha=1[l];[2:v]format=rgba,colorchannelmixer=aa=0.9[g];
[b][l]overlay=0:0:shortest=1[bl];[bl][g]overlay=0:0:shortest=1,fade=in:st=0:d=0.2[v];
[0:a]$VOICE,afade=in:d=0.08,afade=out:st=$(echo "$OL-0.3"|bc):d=0.3[a]" -map "[v]" -map "[a]" -t $OL $V $A "$T/4-outro2.mp4"

# 4. End card (3 s, phone numbers)
ffmpeg -v error -y -loop 1 -t 3 -i $O/end.png -i $SFX/impact.wav -i $SFX/ambient_pad.wav -filter_complex "
[0:v]scale=1080:1920,setsar=1,fade=in:st=0:d=0.3,fade=out:st=2.7:d=0.3[v];
[1:a]volume=0.6[i];[2:a]atrim=0:3,volume=0.4,afade=in:d=0.2,afade=out:st=2.4:d=0.6[p];
[i][p]amix=inputs=2:duration=longest:normalize=0,atrim=0:3[a]" -map "[v]" -map "[a]" -t 3 $V $A "$T/5-end.mp4"

printf "file '%s'\n" 1-hook.mp4 2-property.mp4 4-outro2.mp4 5-end.mp4 > "$T/list.txt"
ffmpeg -v error -y -f concat -safe 0 -i "$T/list.txt" $V $A -movflags +faststart out/vega-homes-reel.mp4
ffprobe -v error -show_entries format=duration -of csv=p=0 out/vega-homes-reel.mp4
