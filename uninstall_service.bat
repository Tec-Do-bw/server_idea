@echo off
echo ============================================
echo   Uninstall Supervisor Windows Service
echo   (Requires Administrator privileges)
echo ============================================
echo.

net session >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Please run this script as Administrator.
    echo Right-click -^> Run as administrator
    pause
    exit /b 1
)

echo Stopping service ...
python -m supervisor.services stop 2>nul

echo Removing service ...
python -m supervisor.services remove

if errorlevel 1 (
    echo [ERROR] Service removal failed.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Service removed successfully.
echo ============================================
echo.
pause
