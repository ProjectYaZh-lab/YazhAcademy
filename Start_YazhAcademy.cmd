@echo off
setlocal
cd /d "%~dp0"
title YazhAcademy - Windows quick start
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0windows\bootstrap.ps1"
if errorlevel 1 (
  echo.
  echo Startup was not completed. Read the message above.
  echo More help: docs\WINDOWS.md
  pause
)
