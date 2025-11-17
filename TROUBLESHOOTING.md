# FITT Project - Troubleshooting & Solutions Guide

## 🔧 COMMON ISSUES & FIXES

### PYTHON PACKAGE INSTALLATION ISSUES

#### ❌ Issue: "ModuleNotFoundError: No module named 'mediapipe'"

**When it happens:**
- Running `python setup.py`
- Importing in Python scripts

**Root Cause:**
- mediapipe not installed
- Installed in wrong Python environment
- pip pointing to wrong location

**Solutions:**

**Solution 1 - Direct Installation (RECOMMENDED)**
```powershell
python -m pip install mediapipe
```

**Solution 2 - Specific Version**
```powershell
python -m pip install mediapipe==0.8.9.1
```

**Solution 3 - No Cache**
```powershell
python -m pip install mediapipe --no-cache-dir
```

**Solution 4 - Force Reinstall**
```powershell
python -m pip install --force-reinstall mediapipe
```

**Verify Installation:**
```powershell
python -c "import mediapipe; print(mediapipe.__version__)"
# Should print: 0.8.9.1 or higher
```

---

#### ❌ Issue: "ERROR: Could not find a version that satisfies the requirement imutils"

**Root Cause:**
- Using `--only-binary` flag (imutils has no binary wheel)
- Network issues during download
- PyPI repository problems

**Solutions:**

**Solution 1 - Allow Building from Source**
```powershell
python -m pip install imutils
# Allows compilation from .tar.gz source
```

**Solution 2 - Alternative Installation**
```powershell
python -m pip install imutils --no-binary :all:
```

**Solution 3 - Manual Install from GitHub**
```powershell
pip install git+https://github.com/jrosebr1/imutils.git
```

---

#### ❌ Issue: "pip: Permission denied" or "not writeable"

**Root Cause:**
- Virtual environment not activated
- pip using system Python instead of venv

**Solutions:**

**Solution 1 - Use Python Module**
```powershell
python -m pip install package_name
# More reliable than bare 'pip' command
```

**Solution 2 - Upgrade pip First**
```powershell
python -m pip install --upgrade pip
python -m pip install mediapipe opencv-python imutils flask-cors
```

**Solution 3 - User Installation**
```powershell
python -m pip install --user package_name
```

---

#### ❌ Issue: Installation Hangs or Freezes

**Root Cause:**
- Network timeout
- Slow internet connection
- Large package (mediapipe is ~200MB)
- PyPI server busy

**Solutions:**

**Solution 1 - Timeout Increase**
```powershell
python -m pip install --default-timeout=1000 mediapipe
```

**Solution 2 - Different PyPI Mirror**
```powershell
python -m pip install -i https://mirrors.aliyun.com/pypi/simple/ mediapipe
# Or use Alibaba mirror (faster in some regions)
```

**Solution 3 - Install Individually**
```powershell
python -m pip install numpy
python -m pip install mediapipe
python -m pip install opencv-python
python -m pip install imutils
```

**Solution 4 - Continue from Interrupt**
```powershell
# After Ctrl+C:
python -m pip install --no-deps mediapipe
# Then install dependencies separately
```

---

### NPM INSTALLATION ISSUES

#### ❌ Issue: "npm ERR! code ERESOLVE, could not resolve dependency tree"

**Root Cause:**
- Conflicting dependency versions
- Package version incompatibilities

**Solutions:**

**Solution 1 - Legacy Peer Deps (RECOMMENDED)**
```powershell
npm install --legacy-peer-deps
```

**Solution 2 - Force Resolution**
```powershell
npm install --force
```

**Solution 3 - Clean Install**
```powershell
rm -r node_modules
rm package-lock.json
npm install --legacy-peer-deps
```

---

#### ❌ Issue: "npm ERR! code ETIMEDOUT, network timeout"

**Root Cause:**
- Network issues
- npm registry slow
- Large packages timing out

**Solutions:**

**Solution 1 - Increase Timeout**
```powershell
npm config set fetch-timeout 60000
npm install
```

**Solution 2 - Offline Mode**
```powershell
npm install --offline
```

**Solution 3 - Alternative Registry**
```powershell
npm config set registry https://registry.npmmirror.com
npm install
npm config set registry https://registry.npmjs.org/  # Reset
```

**Solution 4 - Reinstall npm**
```powershell
npm install -g npm@latest
npm install
```

---

#### ❌ Issue: "node_modules exists but empty or corrupted"

**Root Cause:**
- Installation interrupted
- Disk space insufficient
- Corrupted files

**Solutions:**

**Solution 1 - Complete Reinstall**
```powershell
rm -r node_modules
rm package-lock.json
npm install --legacy-peer-deps
```

**Solution 2 - Check Disk Space**
```powershell
# Check available space (need ~2GB)
Get-Volume | Select-Object DriveLetter, Size, SizeRemaining

# If low, clean up:
npm cache clean --force
```

**Solution 3 - Repair**
```powershell
npm install --save
npm audit fix
```

---

### APPLICATION STARTUP ISSUES

#### ❌ Issue: "Address already in use :5000" or ":3000"

**Root Cause:**
- Application already running
- Another app using same port
- Process not properly terminated

**Solutions:**

**Solution 1 - Find and Kill Process**
```powershell
# Find process on port 5000
netstat -ano | findstr :5000
# Output: TCP    0.0.0.0:5000  LISTENING  12345

# Kill process (replace 12345 with actual PID)
taskkill /PID 12345 /F
```

**Solution 2 - Use Different Port**
Edit `setup.py` - change:
```python
if __name__ == '__main__':
    app.run(host='127.0.0.1', port=5000, debug=True)
```
To:
```python
if __name__ == '__main__':
    app.run(host='127.0.0.1', port=5001, debug=True)  # New port
```

**Solution 3 - Wait and Retry**
```powershell
# Wait for port to be released
Start-Sleep -Seconds 5
python setup.py
```

---

#### ❌ Issue: Backend starts but Frontend can't connect

**Root Cause:**
- CORS not enabled
- Backend not actually running
- Firewall blocking
- Wrong URL in frontend

**Solutions:**

**Solution 1 - Verify Backend Running**
```powershell
# Check if backend responding
curl http://127.0.0.1:5000/
# Should return some content, not connection error

# Or test in browser
# http://127.0.0.1:5000/
```

**Solution 2 - Verify CORS Configured**
Check `setup.py` includes:
```python
from flask_cors import CORS
app = Flask(__name__)
CORS(app)  # Must be before routes
```

**Solution 3 - Check Firewall**
```powershell
# Allow Flask through Windows Firewall
netsh advfirewall firewall add rule name="Flask 5000" dir=in action=allow protocol=tcp localport=5000
```

**Solution 4 - Correct Frontend URL**
In React component, check API calls use:
```javascript
// Correct
const response = await axios.get('http://127.0.0.1:5000/api/endpoint');

// Wrong (will fail)
const response = await axios.get('http://localhost:5000/api/endpoint');
```

---

#### ❌ Issue: React won't start - "npm ERR! missing script"

**Root Cause:**
- package.json scripts incorrect
- npm version mismatch
- react-scripts not installed

**Solutions:**

**Solution 1 - Use Correct Script**
```powershell
# Correct command:
npm run:frontend
# or
npm start

# Not:
npm run dev    # This tries to run both backend and frontend
```

**Solution 2 - Install react-scripts**
```powershell
npm install react-scripts@5.0.0
```

**Solution 3 - Check package.json Scripts**
Verify these exist in package.json:
```json
"scripts": {
  "dev": "concurrently npm:run:*",
  "run:frontend": "react-scripts start",
  "run:backend": "python3 setup.py",
  "build": "react-scripts build",
  "start": "react-scripts start"
}
```

---

### RUNTIME ERRORS

#### ❌ Issue: "CORS policy: No 'Access-Control-Allow-Origin' header"

**Root Cause:**
- Flask-CORS not enabled
- CORS headers not sent by backend

**Solutions:**

**Solution 1 - Verify CORS Enabled**
`setup.py` must have:
```python
from flask_cors import CORS
app = Flask(__name__)
CORS(app)  # Enable CORS for all routes
```

**Solution 2 - Add Manual CORS Headers**
If above doesn't work, add to routes:
```python
@app.route('/api/data')
def get_data():
    response = jsonify(data)
    response.headers['Access-Control-Allow-Origin'] = '*'
    return response
```

**Solution 3 - Test CORS**
```powershell
# Test from command line
curl -H "Origin: http://localhost:3000" http://127.0.0.1:5000/
```

---

#### ❌ Issue: "Camera/Webcam not accessible"

**Root Cause:**
- Browser permission denied
- Camera in use by another app
- Camera driver issues
- HTTPS not enabled (some browsers require it)

**Solutions:**

**Solution 1 - Grant Browser Permission**
1. Browser asks: "Allow camera?"
2. Click "Allow"
3. Check Windows Settings → Privacy → Camera
4. Enable camera for your browser

**Solution 2 - Close Other Camera Apps**
```powershell
# Close:
- Zoom
- Teams
- Discord
- OBS
- Skype
- Any other video app
```

**Solution 3 - Update Camera Drivers**
- Device Manager → Cameras
- Right-click → Update driver
- Or download from manufacturer

**Solution 4 - Use HTTPS for Remote**
For production:
- Enable HTTPS
- Use `https://` instead of `http://`
- Some browsers require HTTPS for camera access

**Solution 5 - Test Camera First**
```powershell
# Test with Windows built-in camera app
Start-Process ms-settings:
# Then: Privacy & Security → Camera
```

---

#### ❌ Issue: "Pose detection not working or showing no landmarks"

**Root Cause:**
- Poor lighting
- Camera angle wrong
- Person too far from camera
- MediaPipe model issues

**Solutions:**

**Solution 1 - Improve Lighting**
- Position in well-lit area
- Avoid backlight
- Avoid shadows on face/body

**Solution 2 - Better Camera Angle**
- Camera at chest level
- Full body visible
- 2-3 meters away from camera
- Camera facing directly at person

**Solution 3 - Check Model Confidence**
In `PoseModule.py`, check:
```python
min_detection_confidence=0.5  # Lower = more sensitive
```
Change to:
```python
min_detection_confidence=0.3  # More permissive
```

**Solution 4 - Verify MediaPipe**
```powershell
python -c "import mediapipe; mp = mediapipe.solutions.pose; print('MediaPipe OK')"
```

---

### PERFORMANCE ISSUES

#### ❌ Issue: App runs very slowly, high CPU usage

**Root Cause:**
- Real-time pose detection is CPU-intensive
- Running on older/slower CPU
- Too many background processes

**Solutions:**

**Solution 1 - Reduce Video Quality**
In `setup.py`, modify:
```python
img = cv2.resize(img, (800, 600))  # Lower resolution
# Or even lower:
img = cv2.resize(img, (640, 480))
```

**Solution 2 - Lower Processing Frequency**
Process every N frames instead of all:
```python
frame_count = 0
if frame_count % 3 == 0:  # Process every 3rd frame
    # Perform pose detection
frame_count += 1
```

**Solution 3 - Close Background Apps**
```powershell
# Close unnecessary applications
tasklist  # See what's running
taskkill /IM app_name.exe /F  # Kill specific app
```

**Solution 4 - Use Better Hardware**
- Faster CPU recommended
- 8GB+ RAM recommended
- SSD for storage

---

### WINDOWS-SPECIFIC ISSUES

#### ❌ Issue: PowerShell execution policy error

**Root Cause:**
- PowerShell execution policy prevents script running

**Solutions:**

**Solution 1 - Run as Administrator**
```powershell
# Right-click PowerShell → "Run as administrator"
# Then try install.ps1 again
.\install.ps1
```

**Solution 2 - Bypass Policy (Temporary)**
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**Solution 3 - Change Policy (Permanent)**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
# Then:
.\install.ps1
```

---

#### ❌ Issue: Python not found in PATH

**Root Cause:**
- Python not added to system PATH
- Using wrong Python version
- Conda environment not activated

**Solutions:**

**Solution 1 - Use Full Path**
```powershell
C:\Python312\python.exe -m pip install mediapipe
# Instead of: python -m pip install mediapipe
```

**Solution 2 - Add to PATH**
1. Windows Search → "Environment Variables"
2. Edit System Environment Variables
3. Click "Environment Variables"
4. Edit PATH
5. Add: `C:\Python312` (your Python location)
6. Click OK
7. Restart PowerShell/CMD

**Solution 3 - Use python3**
```powershell
python3 --version
python3 -m pip install mediapipe
```

---

## 🎯 QUICK REFERENCE - MOST COMMON FIXES

### "Application won't start"
```powershell
# Step 1:
python -m pip install mediapipe opencv-python imutils flask-cors

# Step 2:
npm install --legacy-peer-deps

# Step 3:
npm run dev
```

### "Backend connects but nothing works"
```powershell
# Verify backend running:
curl http://127.0.0.1:5000/

# Check CORS enabled in setup.py:
# from flask_cors import CORS
# CORS(app)
```

### "npm install stuck"
```powershell
# Stop (Ctrl+C), then:
npm cache clean --force
npm install --legacy-peer-deps --no-audit
```

### "Port already in use"
```powershell
# Find process:
netstat -ano | findstr :5000

# Kill it:
taskkill /PID <PID> /F
```

### "Camera won't work"
```powershell
# 1. Grant permission in browser
# 2. Check Windows camera settings
# 3. Close other apps using camera
# 4. Try different browser
```

---

## 📞 FINAL TROUBLESHOOTING STEPS

If nothing above works:

### Step 1: Clean Installation
```powershell
# Remove everything and start fresh
rm -r node_modules
rm package-lock.json
rm -r env
python -m venv env
env\Scripts\Activate.ps1
python -m pip install --upgrade pip
python -m pip install mediapipe opencv-python imutils flask-cors matplotlib
npm cache clean --force
npm install --legacy-peer-deps
```

### Step 2: Check System Resources
```powershell
# Verify hardware:
Get-CimInstance Win32_ComputerSystem | Select TotalPhysicalMemory
Get-CimInstance Win32_Processor | Select MaxClockSpeed

# Should have at least:
# - 4GB RAM
# - 2+ CPU cores
```

### Step 3: Update Everything
```powershell
python -m pip install --upgrade pip setuptools wheel
npm install -g npm@latest
```

### Step 4: Check Logs
```powershell
# Run with verbose output:
npm install --verbose
python -m pip install --verbose mediapipe
```

---

**Last Updated:** November 12, 2025  
**For Additional Help:** Check README.md or INSTALLATION_REPORT.md
