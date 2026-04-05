@echo off
echo Stopping all processes ...
supervisorctl -c "%~dp0supervisord.conf" shutdown

if errorlevel 1 (
    echo [ERROR] Failed to stop. Supervisor may not be running.
) else (
    echo All processes stopped.
)
echo.
pause
