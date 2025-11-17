@echo off
REM Installation script for FITT Virtual Gym Trainer
REM This script will install all missing dependencies

setlocal enabledelayedexpansion
set "PROJECT_DIR=%~dp0"

echo.
echo ========================================
echo FITT Installation Script
echo ========================================
echo.
echo Project Directory: %PROJECT_DIR%
echo.

REM Check Python
echo Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python not found!
    pause
    exit /b 1
)
python --version

REM Check Node.js
echo.
echo Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js not found!
    pause
    exit /b 1
)
node --version

REM Install Python packages
echo.
echo ========================================
echo Installing Python packages...
echo ========================================
python -m pip install --upgrade pip setuptools wheel
python -m pip install mediapipe opencv-python imutils flask-cors matplotlib

if %errorlevel% neq 0 (
    echo WARNING: Some Python packages may not have installed correctly
) else (
    echo Python packages installed successfully!
)

REM Install Node modules
echo.
echo ========================================
echo Installing Node.js packages...
echo ========================================
call npm install --legacy-peer-deps --no-audit --no-fund

if %errorlevel% neq 0 (
    echo WARNING: npm install encountered issues
    echo Trying alternative method...
    call npm install
) else (
    echo Node.js packages installed successfully!
)

REM Summary
echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Open a new terminal
echo 2. Run: npm run dev
echo    OR
echo 3. Run backend: python setup.py
echo 4. Run frontend: npm run:frontend
echo.
echo The app will start on:
echo - Frontend: http://localhost:3000
echo - Backend: http://127.0.0.1:5000
echo.
pause
