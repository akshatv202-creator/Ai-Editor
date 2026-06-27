# Windows Setup Guide (Step by Step)

## QUICK PREVIEW (No Install Needed!)

1. Go to: https://github.com/akshatv202-creator/Ai-Editor
2. Click green "Code" button → "Download ZIP"
3. Extract the ZIP folder on your Desktop
4. Open the folder → go to `edit` folder
5. Double-click `index.html`
6. Chrome opens → animation plays automatically!

That's it! You can see your reel animation right now.

---

## FULL SETUP (to render MP4 videos)

Follow these steps ONE TIME. After that, you can render unlimited videos.

### Step 1: Install Node.js

1. Open Chrome
2. Go to: https://nodejs.org
3. Click the big green "Download Node.js (LTS)" button
4. A file downloads (like `node-v22.x.x-x64.msi`)
5. Double-click the downloaded file
6. Click: Next → Next → Next → Install → Finish
7. Done!

**Verify:** Press `Win + R`, type `cmd`, press Enter. Then type:
```
node --version
```
You should see something like `v22.12.0`

### Step 2: Install FFmpeg

1. Go to: https://www.gyan.dev/ffmpeg/builds/
2. Under "Release builds", click "ffmpeg-release-essentials.zip"
3. A ZIP file downloads (~80MB)
4. Right-click the ZIP → "Extract All" → Extract to `C:\ffmpeg`
5. Open the extracted folder — you'll see a folder like `ffmpeg-7.x-essentials_build`
6. Open that folder → open `bin` folder
7. Copy the path. It should be something like: `C:\ffmpeg\ffmpeg-7.1-essentials_build\bin`

**Add to PATH (so Windows can find it):**
1. Press `Win` key, type "Environment Variables", click "Edit the system environment variables"
2. Click "Environment Variables..." button at the bottom
3. Under "System variables", find "Path", click it, click "Edit"
4. Click "New"
5. Paste: `C:\ffmpeg\ffmpeg-7.1-essentials_build\bin` (use YOUR actual path)
6. Click OK → OK → OK

**Verify:** Open a NEW cmd window and type:
```
ffmpeg -version
```
You should see version info (not "not recognized")

### Step 3: Install HyperFrames

Open Command Prompt (Win + R → cmd → Enter) and type:
```
npm install -g hyperframes
```
Wait for it to finish (takes ~30 seconds).

### Step 4: Clone Your Repo

```
cd Desktop
git clone https://github.com/akshatv202-creator/Ai-Editor.git
cd Ai-Editor
```

If you don't have Git: Go to https://git-scm.com/download/win → download → install (click Next through everything) → then run the command above again.

### Step 5: Preview

```
cd edit
npx hyperframes preview
```
Your browser opens with a video player! You can play, pause, scrub through your reel.

### Step 6: Render to MP4

```
npx hyperframes render --output my-reel.mp4
```
Wait ~20 seconds. Your MP4 is ready!

### Step 7: Play it

```
start my-reel.mp4
```
Windows Media Player opens and plays your reel!

---

## TROUBLESHOOTING

| Problem | Fix |
|---------|-----|
| "node is not recognized" | Restart your computer after installing Node.js |
| "ffmpeg is not recognized" | Make sure you added the `bin` folder to PATH, then open a NEW cmd |
| "npm is not recognized" | Same as node — restart computer |
| "git is not recognized" | Install Git from https://git-scm.com/download/win |
| Preview doesn't open browser | Manually open http://localhost:3002 in Chrome |
| Render fails about Chrome | Run: `npx hyperframes doctor` to diagnose |

---

## WHAT EACH COMMAND DOES

| Command | What it does |
|---------|-------------|
| `npx hyperframes preview` | Opens your video in browser with a player |
| `npx hyperframes render --output video.mp4` | Creates the final MP4 file |
| `npx hyperframes lint` | Checks for errors in your composition |
| `npx hyperframes doctor` | Diagnoses setup problems |

---

## QUICK COMMANDS CHEAT SHEET

Open Command Prompt, then:

```batch
cd Desktop\Ai-Editor\edit
npx hyperframes preview
```

To render:
```batch
cd Desktop\Ai-Editor\edit
npx hyperframes render --output my-reel.mp4
```

To open the rendered video:
```batch
start my-reel.mp4
```
