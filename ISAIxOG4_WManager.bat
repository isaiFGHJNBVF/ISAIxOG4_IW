@echo off
chcp 65001 >nul
title ISAIxOG4 - Wallpaper Manager
mode con: cols=68 lines=26

:: Enable ANSI 24-bit TrueColor Gradient
for /f %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "R1=%ESC%[38;2;255;18;31m"
set "R2=%ESC%[38;2;255;65;75m"
set "R3=%ESC%[38;2;255;115;125m"
set "R4=%ESC%[38;2;255;165;170m"
set "R5=%ESC%[38;2;255;210;215m"
set "WHT=%ESC%[38;2;245;245;250m"
set "GRY=%ESC%[38;2;140;140;155m"
set "GRN=%ESC%[38;2;80;250;123m"
set "YLW=%ESC%[38;2;255;215;100m"
set "RST=%ESC%[0m"

set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "BASE_URL=https://github.com/isaiFGHJNBVF/ISAIxOG4_IW/raw/main/exe"

:menu
cls
echo.
echo %R1%  ╔══════════════════════════════════════════════════════════════╗%RST%
echo %R2%  ║             ISAIxOG4  -  LIVE WALLPAPER MANAGER              ║%RST%
echo %R3%  ║          Interactive ASCII Eye Desktop Experience            ║%RST%
echo %R4%  ╚══════════════════════════════════════════════════════════════╝%RST%
echo.
echo %R2%    [1]%WHT% Install ^& Setup %GRY%(Choose Crimson_Eye or Sharingan_Eye)%RST%
echo %R3%    [2]%WHT% Uninstall       %GRY%(Stop ^& Remove from shell:startup)%RST%
echo %R4%    [3]%WHT% End Task        %GRY%(Stop running wallpaper)%RST%
echo %R5%    [4]%WHT% Start Now       %GRY%(Launch without restarting PC)%RST%
echo %GRY%    [5] Exit%RST%
echo.
echo %R1%  ──────────────────────────────────────────────────────────────%RST%
set "choice="
set /p choice="%R3%  Select an option (1-5): %WHT%"

if "%choice%"=="1" goto install_menu
if "%choice%"=="2" goto uninstall
if "%choice%"=="3" goto endtask
if "%choice%"=="4" goto startnow
if "%choice%"=="5" exit /b 0
goto menu

:install_menu
cls
echo.
echo %R1%  ╔══════════════════════════════════════════════════════════════╗%RST%
echo %R2%  ║                   SELECT WALLPAPER EDITION                   ║%RST%
echo %R3%  ╚══════════════════════════════════════════════════════════════╝%RST%
echo.
echo %R1%    [1]%WHT% Crimson_Eye   %GRY%(Crimson ASCII Eye with twinkling stars)%RST%
echo %R3%    [2]%WHT% Sharingan_Eye %GRY%(Sharingan ASCII Eye edition)%RST%
echo %GRY%    [3] Back to Main Menu%RST%
echo.
echo %R1%  ──────────────────────────────────────────────────────────────%RST%
set "eye="
set /p eye="%R3%  Choose edition (1-3): %WHT%"

if "%eye%"=="1" (
    set "TARGET_EXE=Crimson_Eye.exe"
    goto do_install
)
if "%eye%"=="2" (
    set "TARGET_EXE=Sharingan_Eye.exe"
    goto do_install
)
if "%eye%"=="3" goto menu
goto install_menu

:do_install
echo.
echo %YLW%  [*] Stopping any running wallpaper...%RST%
taskkill /f /im Crimson_Eye.exe >nul 2>&1
taskkill /f /im Sharingan_Eye.exe >nul 2>&1

echo %R3%  [*] Downloading %TARGET_EXE% to shell:startup...%RST%
echo.
curl -L --progress-bar -o "%STARTUP_DIR%\%TARGET_EXE%" "%BASE_URL%/%TARGET_EXE%"

if %errorlevel% neq 0 (
    echo.
    echo %R1%  [ERROR] Download failed. Check your internet or antivirus.%RST%
    echo.
    pause
    goto menu
)

echo.
echo %GRN%  [SUCCESS] %TARGET_EXE% installed to shell:startup!%RST%
echo %WHT%  Please RESTART your PC, or use Option [4] to start it now.%RST%
echo.
pause
goto menu

:uninstall
echo.
echo %YLW%  [*] Stopping running wallpapers...%RST%
taskkill /f /im Crimson_Eye.exe >nul 2>&1
taskkill /f /im Sharingan_Eye.exe >nul 2>&1

set "REMOVED=0"
if exist "%STARTUP_DIR%\Crimson_Eye.exe" (
    del /f /q "%STARTUP_DIR%\Crimson_Eye.exe"
    echo %GRN%  [SUCCESS] Removed Crimson_Eye.exe from shell:startup.%RST%
    set "REMOVED=1"
)
if exist "%STARTUP_DIR%\Sharingan_Eye.exe" (
    del /f /q "%STARTUP_DIR%\Sharingan_Eye.exe"
    echo %GRN%  [SUCCESS] Removed Sharingan_Eye.exe from shell:startup.%RST%
    set "REMOVED=1"
)
if "%REMOVED%"=="0" (
    echo %GRY%  [INFO] No installed wallpaper found in shell:startup.%RST%
)
echo.
pause
goto menu

:endtask
echo.
set "STOPPED=0"
taskkill /f /im Crimson_Eye.exe >nul 2>&1 && set "STOPPED=1"
taskkill /f /im Sharingan_Eye.exe >nul 2>&1 && set "STOPPED=1"
if "%STOPPED%"=="1" (
    echo %GRN%  [SUCCESS] Wallpaper process stopped.%RST%
) else (
    echo %GRY%  [INFO] No wallpaper is currently running.%RST%
)
echo.
pause
goto menu

:startnow
echo.
set "STARTED=0"
if exist "%STARTUP_DIR%\Crimson_Eye.exe" (
    start "" "%STARTUP_DIR%\Crimson_Eye.exe"
    echo %GRN%  [SUCCESS] Crimson_Eye.exe is now running!%RST%
    set "STARTED=1"
)
if exist "%STARTUP_DIR%\Sharingan_Eye.exe" (
    start "" "%STARTUP_DIR%\Sharingan_Eye.exe"
    echo %GRN%  [SUCCESS] Sharingan_Eye.exe is now running!%RST%
    set "STARTED=1"
)
if "%STARTED%"=="0" (
    echo %R1%  [ERROR] No wallpaper installed yet. Run Option [1] first.%RST%
)
echo.
pause
goto menu
