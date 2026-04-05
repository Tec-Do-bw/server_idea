@echo off
echo ============================================
echo   Supervisor-Win Installer
echo ============================================
echo.

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found. Please install Python and add to PATH.
    pause
    exit /b 1
)

REM Install supervisor-win
echo [1/3] Installing supervisor-win ...
pip install supervisor-win
if errorlevel 1 (
    echo [ERROR] Install failed. Check network or pip config.
    pause
    exit /b 1
)

REM Create directories
echo [2/3] Creating directories ...
if not exist "logs" mkdir logs
if not exist "scripts" mkdir scripts

REM Create sample script
echo [3/3] Creating sample script ...
if not exist "scripts\script1.py" (
    echo import time > scripts\script1.py
    echo import datetime >> scripts\script1.py
    echo. >> scripts\script1.py
    echo while True: >> scripts\script1.py
    echo     print(f"[{datetime.datetime.now()}] script1 running...") >> scripts\script1.py
    echo     time.sleep(5) >> scripts\script1.py
)

echo.
echo ============================================
echo   Install complete!
echo ============================================
echo.
echo Next steps:
echo   1. Edit supervisord.conf to add your Python scripts
echo   2. Run start.bat to launch the manager
echo   3. Open http://127.0.0.1:9001 in browser
echo      Username: admin   Password: admin123
echo.
pause
