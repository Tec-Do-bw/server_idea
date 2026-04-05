@echo off
echo ============================================
echo   Process Status
echo ============================================
echo.
supervisorctl -c "%~dp0supervisord.conf" status

if errorlevel 1 (
    echo.
    echo [ERROR] Cannot connect. Supervisor may not be running.
    echo Run start.bat first.
)
echo.
pause
