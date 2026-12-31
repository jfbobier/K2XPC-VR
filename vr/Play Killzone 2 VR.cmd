@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Killzone 2 - OpenXR
set "player=%~dp0K2VR\Play.ps1"
if not exist "%player%" (
    echo Keep the K2VR folder next to this launcher.
    pause
    exit /b 1
)
if not "%~1"=="" goto arguments
echo.
echo   KILLZONE 2  /  OPENXR
echo.
echo   1   Simulator        Laptop preview without a headset
echo   2   Headset          Start here with a connected OpenXR headset
echo   3   RTX 5090         4K per eye, 200 game fps requested
echo   Q   Quit
echo.
echo   This menu uses alternating stereo. For both eyes on each frame,
echo   choose Simultaneous stereo in Killzone VR Settings.exe.
echo   Press F7 during play to recenter. Keep this window open.
echo.
choice /c 123Q /n /m "  Choose 1, 2, 3 or Q: "
if errorlevel 4 exit /b 0
if errorlevel 3 (set "mode=5090") else if errorlevel 2 (set "mode=Headset") else if errorlevel 1 (set "mode=Simulator") else exit /b 1
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%player%" -Mode %mode%
goto result
:arguments
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%player%" %*
:result
set "status=%errorlevel%"
if not "%status%"=="0" (
    echo.
    echo Check the message above and the logs in K2VR\Local.
    pause
)
exit /b %status%
