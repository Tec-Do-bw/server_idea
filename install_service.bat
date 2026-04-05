@echo off
echo ============================================
echo   Install Supervisor as Windows Service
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

echo Installing Windows service ...
python -m supervisor.services install -c "%~dp0supervisord.conf"

if errorlevel 1 (
    echo [ERROR] Service install failed.
    pause
    exit /b 1
)

echo Starting service ...
python -m supervisor.services start

if errorlevel 1 (
    echo [ERROR] Service start failed.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Service installed and started!
echo   Supervisor will auto-start on boot.
echo ============================================
echo.
pause
