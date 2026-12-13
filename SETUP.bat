@echo off
title OVRDOSE Pinger - setup
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Get the LTS version from https://nodejs.org then run this again.
  start https://nodejs.org
  pause
  exit /b
)
echo Installing build tools (first time takes a couple of minutes)...
call npm install
if errorlevel 1 ( echo Install failed - see above. & pause & exit /b )
call npm run configure
echo.
echo All set. Use "TEST APP.bat" to try it, "BUILD INSTALLER.bat" to make the installer,
echo and "PUBLISH UPDATE.bat" to ship an update to everyone.
pause
