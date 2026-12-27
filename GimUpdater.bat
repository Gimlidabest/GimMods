@echo off
title GimMods updater
cd /d "%~dp0"
set "GIM_WOW_DIR=%~dp0."
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex ((New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/Gimlidabest/GimMods/main/GimUpdater.ps1'))"
echo.
pause
