# FITT Installation Script (PowerShell)
# This script will install all missing dependencies for the FITT project

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "FITT Installation Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$PROJECT_DIR = Get-Location
Write-Host "Project Directory: $PROJECT_DIR" -ForegroundColor Yellow
Write-Host ""

# Check Python
Write-Host "Checking Python installation..." -ForegroundColor Green
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Python not found!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check Node.js
Write-Host ""
Write-Host "Checking Node.js installation..." -ForegroundColor Green
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Node.js not found!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Install Python packages
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installing Python packages..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Upgrading pip, setuptools, and wheel..." -ForegroundColor Yellow
python -m pip install --upgrade pip setuptools wheel

Write-Host ""
Write-Host "Installing required packages:" -ForegroundColor Yellow
Write-Host "  - mediapipe" -ForegroundColor Yellow
Write-Host "  - opencv-python" -ForegroundColor Yellow
Write-Host "  - imutils" -ForegroundColor Yellow
Write-Host "  - flask-cors" -ForegroundColor Yellow
Write-Host "  - matplotlib" -ForegroundColor Yellow
Write-Host "" -ForegroundColor Yellow

python -m pip install mediapipe opencv-python imutils flask-cors matplotlib

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Python packages installed successfully!" -ForegroundColor Green
} else {
    Write-Host "⚠ WARNING: Some Python packages may not have installed correctly" -ForegroundColor Yellow
    Write-Host "You may need to install them manually or check internet connection" -ForegroundColor Yellow
}

# Install Node modules
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installing Node.js packages (npm)..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

npm install --legacy-peer-deps --no-audit --no-fund

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "⚠ npm install encountered issues, retrying..." -ForegroundColor Yellow
    npm install
}

Write-Host ""
Write-Host "✓ Installation attempt completed!" -ForegroundColor Green

# Summary
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Installation Summary" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next steps:" -ForegroundColor Green
Write-Host ""
Write-Host "Option 1: Run both frontend and backend together" -ForegroundColor Yellow
Write-Host "  Command: npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "Option 2: Run services separately" -ForegroundColor Yellow
Write-Host "  Terminal 1 - Backend: python setup.py" -ForegroundColor White
Write-Host "  Terminal 2 - Frontend: npm run:frontend" -ForegroundColor White
Write-Host ""

Write-Host "The app will be available at:" -ForegroundColor Green
Write-Host "  Frontend: http://localhost:3000" -ForegroundColor White
Write-Host "  Backend:  http://127.0.0.1:5000" -ForegroundColor White
Write-Host ""

Write-Host "Requirements:" -ForegroundColor Green
Write-Host "  ✓ Webcam/Camera access (for pose detection)" -ForegroundColor White
Write-Host "  ✓ Modern web browser (Chrome, Firefox, Edge)" -ForegroundColor White
Write-Host "  ✓ Internet connection (initial setup)" -ForegroundColor White
Write-Host ""

Read-Host "Press Enter to exit"
