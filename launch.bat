@echo off
title APEX KICKERS Tournament Manager
echo.
echo  ===========================================
echo   APEX KICKERS - E-Football Tournament
echo   Tournament Management System
echo  ===========================================
echo.
echo  Launching tournament manager...
echo.

REM Check if Chrome/Edge is available
where chrome >nul 2>&1
if %errorlevel% equ 0 (
    start "" chrome "file:///%CD:/=\\%/index.html"
    goto :launched
)

where msedge >nul 2>&1
if %errorlevel% equ 0 (
    start "" msedge "file:///%CD:/=\\%/index.html"
    goto :launched
)

REM Fallback - use default browser
start "" "file:///%CD:/=\\%/index.html"

:launched
echo.
echo  Tournament manager opened in browser.
echo  Auto-backup folder: .\backup\daily-backup
echo.
echo  Press any key to close this window...
pause >nul