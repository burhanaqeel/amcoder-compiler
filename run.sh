#!/bin/bash

echo "==================================="
echo "    AM Coder Compiler Launcher"
echo "==================================="

# Check if venv exists, if not create it
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
    echo "Virtual environment created."
fi

# Activate the virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

# Run the compiler
echo "Starting AM Coder Compiler..."
python main.py

# Deactivate the virtual environment
deactivate
echo "Environment deactivated. Goodbye!" 