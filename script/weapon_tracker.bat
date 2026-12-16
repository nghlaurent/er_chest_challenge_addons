@echo off
cls

if not exist "input_spoiler_logs\*.txt" (
    echo ERROR: No spoiler_log file found in 'input_spoiler_logs' folder.
    pause
    exit /b
)

echo Weapon Tracker program currently running...
echo.

python .\weapon_tracker.py

echo.
pause