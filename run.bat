@echo off
echo ===================================
echo    AM Coder Compiler Launcher
echo ===================================

REM Check if venv exists, if not create it
if not exist venv (
    echo Creating virtual environment...
    python -m venv venv
    echo Virtual environment created.
)

REM Activate the virtual environment
echo Activating virtual environment...
call venv\Scripts\activate

REM Run the compiler
echo Starting AM Coder Compiler...
python main.py

REM Deactivate the virtual environment
call deactivate
echo Environment deactivated. Goodbye!
pause 