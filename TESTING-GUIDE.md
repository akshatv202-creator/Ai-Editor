# Testing With Your Own Videos

## Step 1: Install Requirements

```bash
# Node.js 22+ (check: node --version)
# FFmpeg (check: ffmpeg -version)
npm install -g hyperframes
```

## Step 2: Get the Project

```bash
git clone https://github.com/nopefallacy/vertical-video-editing-skills.git
cd vertical-video-editing-skills
```

## Step 3: Set Up Your Project

```bash
mkdir -p my-reel/{voiceover,assets/sfx,edit,fonts}
cd my-reel/edit
npx hyperframes init . --non-interactive --example blank
cd ..
```

## Step 4: Add Your Videos

Put your files here:
- `voiceover/talking-head.mp4` — your face-cam video
- `assets/broll-1.mp4` — any B-roll clip
- `assets/screenshot.png` — any screenshot or image

## Step 5: Generate SFX (free, no downloads needed)

```bash
# Whoosh sound
ffmpeg -y -f lavfi -i "anoisesrc=duration=0.45:color=pink:sample_rate=48000:amplitude=0.5" \
  -af "afade=t=in:st=0:d=0.05,afade=t=out:st=0.2:d=0.25,highpass=f=300,lowpass=f=6000" \
  assets/sfx/whoosh.wav

# Click sound
ffmpeg -y -f lavfi -i "sine=frequency=2200:duration=0.04:sample_rate=48000" \
  -af "afade=t=out:st=0.01:d=0.03" \
  assets/sfx/click.wav

# Impact sound
ffmpeg -y -f lavfi -i "sine=frequency=90:duration=0.15:sample_rate=48000" \
  -af "afade=t=out:st=0.03:d=0.12,lowpass=f=500" \
  assets/sfx/impact.wav
```

## Step 6: Copy `edit/index.html`

Use the template from `test-template-with-video.html` in this folder.
Replace these paths:
- `YOUR-TALKING-HEAD.mp4` → your actual video filename
- `YOUR-BROLL.mp4` → your B-roll filename

## Step 7: Preview (LIVE in browser!)

```bash
cd edit
npx hyperframes preview
```

This opens your browser — you can play, pause, scrub the timeline, and see your video with all the motion graphics overlaid!

## Step 8: Render Final MP4

```bash
npx hyperframes render --output my-reel.mp4
```

## Step 9: Verify

```bash
node ../skills/video-editing/scripts/verify-render.mjs my-reel.mp4 --duration 15
```

## Step 10: Upload to Instagram!

The output is 1080x1920 (9:16) — perfect for Reels.
