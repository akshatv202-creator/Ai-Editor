@echo off
echo ================================
echo   AI Editor - Rendering Video
echo ================================
echo.
echo Rendering your reel to MP4...
echo This takes about 20-30 seconds.
echo.
cd edit
npx hyperframes render --output output.mp4
echo.
echo ================================
echo   DONE! Your video is at:
echo   edit\output.mp4
echo ================================
echo.
echo Opening the video now...
start output.mp4
pause
