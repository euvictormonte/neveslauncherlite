@echo off
rem Neves Launcher Lite preview: open the customized settings window from the local build.
start "" /min powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0play.ps1" -Victory "%~dp0target\diag\victory.exe" -Setup