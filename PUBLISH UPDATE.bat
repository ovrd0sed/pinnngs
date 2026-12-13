@echo off
title OVRDOSE Pinger - publish update
cd /d "%~dp0"
echo.
echo  Every copy of the app updates itself from your GitHub releases.
echo  1) Raise "version" in package.json (e.g. 2.0.0 -^> 2.0.1)
echo  2) Add what changed to changelog.json (people see it after updating)
echo.
if "%GH_TOKEN%"=="" (
  if exist gh_token.txt ( set /p GH_TOKEN=<gh_token.txt ) else (
    set /p GH_TOKEN=Paste your GitHub token: 
  )
)
call npm run release
if errorlevel 1 ( echo Publish failed - see above. & pause & exit /b )
echo.
echo Published! Everyone gets the update within 30 minutes (or on next launch).
pause
