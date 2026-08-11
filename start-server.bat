@echo off
cd /d "%~dp0"
title Webcam Hand Cube Server

:: Kill any old server on port 8080 (ignore errors)
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080" ^| findstr "LISTENING"') do taskkill /F /PID %%a >nul 2>&1

echo.
echo  Hand-Controlled Morphing Cube
echo  =============================
echo  Server: http://localhost:8080
echo  Also:   http://127.0.0.1:8080
echo.
echo  Opening browser...
start "" "http://127.0.0.1:8080"
echo  Press Ctrl+C to stop the server.
echo.

py -m http.server 8080
if errorlevel 1 (
  echo.
  echo  Python not found. Install Python or run manually:
  echo  py -m http.server 8080
  pause
)
