# FITT - Quick Start Guide

## 🚀 FASTEST WAY TO GET STARTED (5 minutes)

### Step 1: Install Dependencies
Choose ONE method below:

#### Method A: PowerShell (Recommended for Windows)
```powershell
.\install.ps1
```

#### Method B: Command Prompt (Windows)
```cmd
install.bat
```

#### Method C: Manual Installation
```powershell
# Install Python packages
python -m pip install --upgrade pip setuptools wheel
python -m pip install mediapipe opencv-python imutils flask-cors matplotlib

# Install Node packages
npm install --legacy-peer-deps
```

**Installation Time:** ~5-10 minutes (depends on internet speed)

---

## ▶️ RUN THE APPLICATION

### Option 1: Run Frontend + Backend Together (EASIEST)
```powershell
npm run dev
```
This starts both:
- **Frontend:** http://localhost:3000
- **Backend:** http://127.0.0.1:5000

### Option 2: Run Frontend and Backend Separately
**Terminal 1 - Backend:**
```powershell
python setup.py
```

**Terminal 2 - Frontend:**
```powershell
npm run:frontend
```
or
```powershell
npm start
```

---

## ✅ VERIFICATION CHECKLIST

After installation, verify everything works:

### Check Python Packages
```powershell
python -c "import mediapipe; import cv2; import imutils; print('✓ All Python packages OK')"
```

### Check Node Modules
```powershell
if (Test-Path "node_modules") { echo "✓ Node modules installed" } else { echo "✗ Node modules missing" }
```

### Check Backend Startup
```powershell
python setup.py
# Should show: * Running on http://127.0.0.1:5000/
# Press Ctrl+C to stop
```

### Check Frontend Build
```powershell
npm run build
# Should complete without errors
```

---

## 🎯 WHAT TO DO AFTER STARTUP

1. **Open Browser:** Go to `http://localhost:3000`
2. **Grant Permissions:** Allow camera/webcam access
3. **Select Exercise:** Choose an exercise (e.g., Bicep Curl)
4. **Start Tracking:** Stand in front of camera
5. **Get Feedback:** Real-time posture corrections appear
6. **Track Progress:** View performance metrics

---

## 📊 PROJECT STATUS

### ✓ Already Ready
- React frontend framework
- Flask backend framework
- Python virtual environment
- Node.js and npm

### ✗ Needs Installation
- **mediapipe** (pose detection AI)
- **opencv-python** (computer vision)
- **imutils** (video utilities)
- **Node modules** (React dependencies)

### 📋 Optional (Not Required)
- Pre-recorded exercise videos
- Pre-trained pose models (uses defaults)
- Docker containerization
- Database setup

---

## 🔧 TROUBLESHOOTING

### Issue: "Python not found"
**Solution:**
```powershell
# Verify Python installation
python --version

# If not found, add Python to PATH or use python3
python3 --version
```

### Issue: "npm install stuck/slow"
**Solution:**
```powershell
# Cancel (Ctrl+C) and try alternative
npm install --legacy-peer-deps --no-audit --no-fund
```

### Issue: "mediapipe fails to install"
**Solution:**
```powershell
# Try with specific version
python -m pip install mediapipe==0.8.9.1 --no-cache-dir
```

### Issue: "React app won't start"
**Solution:**
```powershell
# Clear cache and reinstall
rm -r node_modules
npm install --legacy-peer-deps --force
npm start
```

### Issue: "Cannot access camera"
**Solution:**
- Allow camera permissions in Windows Security
- Use HTTPS or localhost (browser requirement)
- Try different browser (Chrome recommended)
- Check camera isn't in use by another app

### Issue: "Backend starts but no connection"
**Solution:**
```powershell
# Check if port 5000 is in use
netstat -ano | findstr :5000

# If in use, kill the process
taskkill /PID <PID> /F

# Or use different port in setup.py
```

---

## 📁 KEY FILES

| File | Purpose |
|------|---------|
| `setup.py` | Flask backend server |
| `PoseModule.py` | Pose detection module |
| `src/App.js` | React main component |
| `package.json` | Frontend dependencies & scripts |
| `install.ps1` | PowerShell installation script |
| `install.bat` | Batch installation script |

---

## 🎓 HOW IT WORKS

```
User (Browser)
     ↓
React Frontend (Port 3000)
     ↓ (HTTP/WebSocket)
Flask Backend (Port 5000)
     ↓
MediaPipe + OpenCV
     ↓
Camera Feed Analysis
     ↓
Real-time Feedback
     ↓ (Back to Browser)
User
```

---

## 💾 PROJECT REQUIREMENTS

### Hardware
- **RAM:** 4GB minimum (8GB recommended)
- **Storage:** 500MB free space
- **Processor:** Multi-core recommended (for video processing)
- **Camera:** USB/Webcam for pose tracking

### Software
- Windows 7 or later (or Linux/Mac)
- Python 3.7+
- Node.js 14+ and npm
- Modern web browser (Chrome, Firefox, Edge)

---

## 📖 WHAT EACH PACKAGE DOES

| Package | Purpose |
|---------|---------|
| **mediapipe** | AI pose detection - detects 33 body landmarks |
| **opencv-python** | Computer vision - video processing & image analysis |
| **imutils** | Video utilities - streaming and video capture |
| **flask-cors** | Enable cross-origin requests between frontend & backend |
| **flask** | Web framework for backend API |
| **react** | Frontend UI framework |
| **react-router-dom** | Navigation between pages |
| **axios** | HTTP requests from frontend |
| **tailwindcss** | Styling framework |
| **chart.js** | Data visualization for progress tracking |

---

## 🎯 NEXT STEPS

1. ✅ Run installation script
2. ✅ Verify Python and Node packages
3. ✅ Start `npm run dev`
4. ✅ Open browser to http://localhost:3000
5. ✅ Grant camera permissions
6. ✅ Start workout and see real-time feedback!

---

## 📞 SUPPORT

### Common Error Messages

**"ModuleNotFoundError: No module named 'mediapipe'"**
```powershell
python -m pip install mediapipe
```

**"Cannot find module 'react'"**
```powershell
npm install
```

**"CORS Error"**
- Flask-CORS is already configured
- Backend should be running on http://127.0.0.1:5000

**"Address already in use"**
- Another app using same port
- Kill previous process or use different port

---

## ✨ FEATURES AVAILABLE

Once running, you can:
- ✓ Track bicep curls with form feedback
- ✓ Get real-time posture corrections
- ✓ Count reps automatically
- ✓ View exercise statistics
- ✓ Track workout progress
- ✓ Get personalized training guidance

---

## 🎬 EXPECTED BEHAVIOR

### On Startup
```
1. Backend starts: "Running on http://127.0.0.1:5000/"
2. Frontend builds: "Compiled successfully!"
3. Browser opens: http://localhost:3000
4. User grants camera permission
5. Pose detection begins in real-time
```

### During Exercise
```
1. Camera captures user
2. MediaPipe detects body landmarks
3. Backend analyzes form
4. Real-time feedback displayed
5. Reps counted automatically
```

---

**Last Updated:** November 12, 2025
**Version:** 1.0
**Status:** Ready for deployment
