@echo off
echo ============================================
echo   Starting Supervisor (foreground mode)
echo   Press Ctrl+C to stop
echo ============================================
echo.
echo Web UI: http://127.0.0.1:9001
echo Username: admin   Password: admin123
echo.

supervisord -n -c "%~dp0supervisord.conf"

if errorlevel 1 (
    echo.
    echo [ERROR] Failed to start. Check if supervisor-win is installed.
    echo Run install.bat first.
    pause
)
