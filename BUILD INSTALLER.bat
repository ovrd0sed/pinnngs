@echo off
title OVRDOSE Pinger - build installer
cd /d "%~dp0"
call npm run dist
if errorlevel 1 ( echo Build failed - see above. & pause & exit /b )
echo.
echo Your installer is in the "dist" folder. Send OVRDOSE-Pinger-Setup-*.exe to your friends.
explorer dist
pause
