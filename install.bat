@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "NO_PAUSE=0"
if /I "%~1"=="--no-pause" set "NO_PAUSE=1"

echo ==================================================
echo   Code::Blocks Config Installer (Windows)
echo ==================================================
echo.

REM 1. Ensure Code::Blocks is closed before replacing configs
tasklist /FI "IMAGENAME eq codeblocks.exe" 2>NUL | find /I "codeblocks.exe" >NUL
if "%ERRORLEVEL%"=="0" (
    echo [ERROR] Code::Blocks is currently running!
    echo Please close Code::Blocks completely and run this script again.
    if "%NO_PAUSE%"=="0" pause
    exit /b 1
)

set "REPO_DIR=%~dp0"
set "SRC_DIR=%REPO_DIR%config"
set "DEST_DIR=%APPDATA%\CodeBlocks"

if not exist "%SRC_DIR%\default.conf" (
    echo [ERROR] Config folder not found at "%SRC_DIR%".
    if "%NO_PAUSE%"=="0" pause
    exit /b 1
)

REM 2. Backup existing %APPDATA%\CodeBlocks config if present
for /f %%T in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "TS=%%T"
set "BACKUP_DIR=%APPDATA%\CodeBlocks_Backup_%TS%"

if exist "%DEST_DIR%" (
    echo [1/2] Backing up existing config to:
    echo       "%BACKUP_DIR%"
    xcopy "%DEST_DIR%\*" "%BACKUP_DIR%\" /E /I /H /Y >NUL
    if errorlevel 1 (
        echo [ERROR] Backup failed! Aborting without modifying "%DEST_DIR%".
        if "%NO_PAUSE%"=="0" pause
        exit /b 1
    )
) else (
    echo [1/2] No existing CodeBlocks config found in "%DEST_DIR%". Creating fresh folder...
    mkdir "%DEST_DIR%"
)

REM 3. Copy customized configuration files
echo [2/2] Applying Code::Blocks customizations to:
echo       "%DEST_DIR%"
xcopy "%SRC_DIR%\*" "%DEST_DIR%\" /E /I /H /Y >NUL
if errorlevel 1 (
    echo [ERROR] Failed to copy configuration files.
    if "%NO_PAUSE%"=="0" pause
    exit /b 1
)

echo.
echo [DONE] All customizations applied successfully!
echo.
echo Notes:
echo  - Font: JetBrains Mono 11pt (install JetBrains Mono if not installed on this PC)
echo  - Format + Save: Ctrl+S (collapses extra inline spaces + AStyle Java style + Save)
echo  - CP Snippets: type "cp" + Ctrl+J (standard) or "acp" + Ctrl+J (advanced)
echo  - Compiler flags: -std=c++17 -O2 -Wall -Wextra -DLOCAL, -Wl,--stack,268435456
if exist "%BACKUP_DIR%" echo  - Previous config backed up at: "%BACKUP_DIR%"
echo.

if "%NO_PAUSE%"=="0" pause
exit /b 0
