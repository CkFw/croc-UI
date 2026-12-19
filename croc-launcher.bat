@echo off
title croc - Send/Receive Files
color 0A
cls
echo.
echo   ========================================
echo   %20croc%20-%20Send^|Receive Files%20
 echo   ========================================
echo.
echo   Starting croc web interface...
echo.

REM Find croc-web.exe in the same folder
set "CROC_WEB=%~dp0croc-web.exe"

if not exist "%CROC_WEB%" (
    echo ERROR: croc-web.exe not found in this folder!
    echo.
    echo Put croc-web.exe next to this launcher file.
    echo.
    pause
    exit /b 1
)

REM Start croc-web in a new window
start "croc-web" /min "%CROC_WEB%"

REM Wait a moment for server to start
timeout /t 2 /nobreak >nul

REM Open browser (croc-web default port is 9014)
start "" "http://localhost:9014"

echo.
echo   croc-web is running!
echo   Browser should have opened automatically.
echo.
echo   To stop: close this window or press Ctrl+C
pause
