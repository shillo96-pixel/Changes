@echo off
REM Phase 1, Task 1.1: System Discovery Scan
REM Create inventory of Claude-related files

setlocal enabledelayedexpansion

echo ========================================
echo Phase 1: System Discovery - Scan Task
echo ========================================
echo.

REM Create temporary directory for scan results
if not exist "%CD%\scan_temp" mkdir "%CD%\scan_temp"

REM Scan known ASCII paths first
echo Scanning known Claude locations...

REM Main Claude directory
if exist "C:\Users\user\.claude" (
    echo Scanning C:\Users\user\.claude
    dir /s /b "C:\Users\user\.claude" > "%CD%\scan_temp\claude_main.txt" 2>&1
)

REM VSCode extensions
if exist "C:\Users\user\.vscode\extensions" (
    echo Scanning VSCode extensions...
    dir /s /b "C:\Users\user\.vscode\extensions\anthropic*" > "%CD%\scan_temp\vscode_extensions.txt" 2>&1
)

REM AppData
if exist "C:\Users\user\AppData\Local\Packages" (
    echo Scanning AppData Packages...
    dir /s /b "C:\Users\user\AppData\Local\Packages\Claude*" > "%CD%\scan_temp\appdata_packages.txt" 2>&1
)

if exist "C:\Users\user\AppData\Roaming" (
    echo Scanning AppData Roaming...
    dir /s /b "C:\Users\user\AppData\Roaming\Claude" > "%CD%\scan_temp\appdata_roaming.txt" 2>&1
)

REM CLI installations
if exist "C:\Users\user\AppData\Local\claude-cli-nodejs" (
    echo Scanning Claude CLI...
    dir /s /b "C:\Users\user\AppData\Local\claude-cli-nodejs" > "%CD%\scan_temp\cli_nodejs.txt" 2>&1
)

REM Program Files
if exist "C:\Program Files\WindowsApps" (
    echo Scanning Program Files WindowsApps...
    dir /s /b "C:\Program Files\WindowsApps\Claude*" > "%CD%\scan_temp\program_files.txt" 2>&1
)

REM Check project directories
echo.
echo Checking for project-specific Claude directories...
if exist "C:\Users\user\dev" (
    echo Scanning C:\Users\user\dev...
    dir /s /b "C:\Users\user\dev\*\.claude" > "%CD%\scan_temp\dev_projects.txt" 2>&1
)

echo.
echo ========================================
echo Scan Complete
echo ========================================
echo Scan results saved to: scan_temp\
echo.

endlocal
