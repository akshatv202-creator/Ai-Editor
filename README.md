# AI Video Editor - Instagram Reels Platform

A creator-grade AI-powered video editing platform for Instagram Reels, TikTok, and YouTube Shorts.

Renders trendy 9:16 vertical videos with motion graphics, kinetic text, editorial design, and SFX — all from code.

## What's Inside

```
Ai-Editor/
├── edit/
│   └── index.html          ← THE VIDEO COMPOSITION (open in browser to preview!)
├── assets/
│   ├── manifest.json       ← Beat-to-asset mapping
│   ├── master_audio.m4a    ← Pre-mixed SFX audio track
│   └── sfx/                ← Sound effects (whoosh, click, riser, impact)
├── fonts/                  ← Fonts for rendering
├── voiceover/              ← Your voiceover files go here
├── script.md              ← Video script with 5 beats
├── test-template-with-video.html  ← Template for adding YOUR OWN videos
├── TESTING-GUIDE.md       ← Step-by-step guide to test
└── README.md              ← You are here
```

## Quick Preview (No Install Needed!)

1. Download this repo (Code → Download ZIP)
2. Open `edit/index.html` in Chrome/Edge/Firefox
3. Watch the 12-second reel animation play!

## Full Render (requires Node.js + FFmpeg)

```bash
npm install -g hyperframes
cd edit
npx hyperframes preview     # Live preview in browser
npx hyperframes render --output output.mp4   # Render to MP4
```

## Features

- 5-beat reel structure (Hook → Context → Reveal → CTA → Closer)
- Kinetic text animations (power3.out, back.out easing)
- Editorial design system (cream paper, ink outlines, accent pills)
- Motion graphics (floating cards, stat counters, chips)
- Rights-free SFX (synthesized via FFmpeg)
- 1080x1920 (9:16) vertical format
- Verified: h264/yuv420p/AAC audio

## Tech Stack

- [HyperFrames](https://github.com/heygen-com/hyperframes) — HTML-to-video rendering engine
- [GSAP](https://gsap.com) — Animation library
- [FFmpeg](https://ffmpeg.org) — Audio/video processing
- [vertical-video-editing-skills](https://github.com/nopefallacy/vertical-video-editing-skills) — Editing brain/skill

## How to Customize

Edit `edit/index.html`:
- Change text content in each scene (`#s1`, `#s2`, etc.)
- Adjust timing with `data-start` and `data-duration`
- Modify animations in the `<script>` section
- Change colors in the `:root` CSS variables

## License

MIT
