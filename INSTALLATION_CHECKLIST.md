# ✅ FITT PROJECT - INSTALLATION CHECKLIST

Date: November 12, 2025  
Project: Fitt - Real-Time Virtual Gym Trainer  
Status: Ready for installation

---

## 📋 PRE-INSTALLATION VERIFICATION

Check these before starting:

- [ ] Windows 10 or 11
- [ ] PowerShell available (press Win + X, select PowerShell)
- [ ] Python 3.12.6 installed (`python --version` shows version)
- [ ] Node.js v20.17.0 installed (`node --version` shows version)
- [ ] npm 10.8.2 installed (`npm --version` shows version)
- [ ] ~350MB free space for Python packages
- [ ] ~2GB free space for Node modules
- [ ] Internet connection active
- [ ] Webcam/camera available for testing

**If all above checked:** Proceed to installation ✓

---

## 🚀 INSTALLATION STEPS

### Step 1: Navigate to Project Directory
```powershell
cd "c:\Users\acer\Downloads\Fitt-A-Real-Time-Virtual-Gym-Trainer-and-Posture-Corrector-main\Fitt-A-Real-Time-Virtual-Gym-Trainer-and-Posture-Corrector-main"
```
- [ ] Successfully navigated to project directory
- [ ] Can see setup.py, PoseModule.py, package.json files

### Step 2: Upgrade Python Tools
```powershell
python -m pip install --upgrade pip setuptools wheel
```
- [ ] Command completed successfully
- [ ] No error messages
- [ ] pip version upgraded (check: `pip --version`)

### Step 3: Install Python Packages (Critical)

**Install one at a time, in this order:**

#### 3a: Install mediapipe
```powershell
python -m pip install mediapipe
```
- [ ] Installation completed
- [ ] Verification: `python -c "import mediapipe; print('✓ OK')"` shows ✓ OK
- [ ] No error messages

**Expected time:** 3-5 minutes (large package ~200MB)

#### 3b: Install opencv-python
```powershell
python -m pip install opencv-python
```
- [ ] Installation completed
- [ ] Verification: `python -c "import cv2; print('✓ OK')"` shows ✓ OK
- [ ] No error messages

**Expected time:** 2-3 minutes (~100MB)

#### 3c: Install imutils
```powershell
python -m pip install imutils
```
- [ ] Installation completed
- [ ] Verification: `python -c "import imutils; print('✓ OK')"` shows ✓ OK
- [ ] No error messages

**Expected time:** <1 minute (~1MB)

#### 3d: Install flask-cors
```powershell
python -m pip install flask-cors
```
- [ ] Installation completed
- [ ] No error messages
- [ ] No warnings about conflicts

**Expected time:** <1 minute

#### 3e: Install matplotlib
```powershell
python -m pip install matplotlib
```
- [ ] Installation completed
- [ ] No error messages

**Expected time:** 1-2 minutes

### Step 4: Verify Python Packages
```powershell
python -m pip list
```
- [ ] Output shows all 4 packages:
  - [ ] mediapipe
  - [ ] opencv-python
  - [ ] imutils
  - [ ] flask-cors
- [ ] All have version numbers
- [ ] No "(missing)" indicators

### Step 5: Install Node Packages (Critical)
```powershell
npm install --legacy-peer-deps
```
- [ ] Installation started (shows "added X packages")
- [ ] Installation completed successfully
- [ ] No fatal errors (warnings are OK)
- [ ] `node_modules` folder now exists (`dir node_modules` shows files)

**Expected time:** 3-5 minutes  
**Expected output:** "added 800+ packages" (might vary)

**If stuck or slow:**
- [ ] Try: `npm install --legacy-peer-deps --no-audit --no-fund`

### Step 6: Verify Node Installation
```powershell
dir node_modules | Measure-Object | Select-Object -ExpandProperty Count
```
- [ ] Shows number > 100 (means 100+ packages installed)
- [ ] If 0 or very small: npm install failed, retry

---

## ✅ VERIFICATION TESTS

### Test 1: Python Backend Can Start
```powershell
python setup.py
```
- [ ] Shows: `* Running on http://127.0.0.1:5000/`
- [ ] No red error text
- [ ] Port 5000 is listening
- [ ] **Then press Ctrl+C to stop**

### Test 2: Frontend Can Build
```powershell
npm run build
```
- [ ] Shows: "Compiled successfully" or similar
- [ ] Creates `build/` folder
- [ ] No red error text
- [ ] **Takes 1-2 minutes, wait for completion**

### Test 3: Ports Available
```powershell
netstat -ano | findstr ":3000"
netstat -ano | findstr ":5000"
```
- [ ] No output (means ports are free)
- [ ] If output appears: Another app using these ports, must stop it

---

## 🎬 FIRST RUN

### Option A: Run Both Together (EASIEST)
```powershell
npm run dev
```
- [ ] Backend starts: See "Running on http://127.0.0.1:5000/"
- [ ] Frontend compiles: See "Compiled successfully!"
- [ ] Browser opens automatically to http://localhost:3000
- [ ] Can see app interface load
- [ ] Both services running simultaneously

**Expected startup time:** 30-60 seconds

### Option B: Run Separately

**Terminal 1 - Backend:**
```powershell
python setup.py
```
- [ ] Shows: `* Running on http://127.0.0.1:5000/`
- [ ] Leave this running

**Terminal 2 - Frontend:**
```powershell
npm run:frontend
```
or
```powershell
npm start
```
- [ ] Shows: `Compiled successfully!`
- [ ] Browser opens to http://localhost:3000
- [ ] Both terminals show running

---

## 🎥 APP FUNCTIONALITY TEST

After app starts, test these features:

### Camera Access
- [ ] Browser shows permission dialog: "Allow camera?"
- [ ] Click "Allow"
- [ ] See video feed in app
- [ ] Video shows in real-time (not frozen)

### Pose Detection
- [ ] Stand in front of camera
- [ ] See skeleton/landmarks on your body
- [ ] Landmarks track your movement in real-time
- [ ] At least 10+ points visible

### Exercise Selection
- [ ] Can select an exercise from menu
- [ ] Options include "Bicep Curl" or similar
- [ ] Exercise page loads

### Rep Counting
- [ ] Perform the exercise
- [ ] Counter increments automatically
- [ ] Should count each rep (up and down motion)

### Feedback Display
- [ ] Form feedback appears (if form is wrong)
- [ ] Corrections suggested in real-time
- [ ] Angle measurements shown
- [ ] Progress displayed

---

## ⚠️ COMMON ISSUES DURING VERIFICATION

### Issue: "python: command not found"
- [ ] Use: `python3 --version` instead
- [ ] Or reinstall Python
- [ ] Refer: TROUBLESHOOTING.md

### Issue: "npm: command not found"
- [ ] Node.js not installed
- [ ] Reinstall Node.js from nodejs.org
- [ ] Restart terminal after installation

### Issue: "Port 5000 already in use"
- [ ] Kill other process: `taskkill /PID <PID> /F`
- [ ] Or use different port in setup.py
- [ ] Refer: TROUBLESHOOTING.md

### Issue: "node_modules still empty"
- [ ] npm install failed
- [ ] Try: `npm install --legacy-peer-deps --force`
- [ ] Check disk space
- [ ] Refer: TROUBLESHOOTING.md

### Issue: "Camera not working"
- [ ] Grant Windows permission to browser
- [ ] Check camera isn't in use by other app
- [ ] Try different browser
- [ ] Restart browser
- [ ] Refer: TROUBLESHOOTING.md

### Issue: "Poses not detected"
- [ ] Ensure good lighting
- [ ] Position body fully in frame
- [ ] Be 2-3 meters from camera
- [ ] Check MediaPipe installed: `python -c "import mediapipe"`
- [ ] Refer: TROUBLESHOOTING.md

---

## 📊 FINAL VERIFICATION CHECKLIST

### Python Environment
- [ ] Python 3.12.6 running (check: `python --version`)
- [ ] All 4 packages installed and importable
- [ ] Flask server starts without errors
- [ ] Backend responds on http://127.0.0.1:5000/

### Node Environment  
- [ ] Node.js v20+ running (check: `node --version`)
- [ ] npm 10+ running (check: `npm --version`)
- [ ] node_modules directory created
- [ ] 100+ packages installed
- [ ] Frontend builds without errors
- [ ] Frontend runs on http://localhost:3000

### Application Features
- [ ] App loads in browser
- [ ] Camera permission available
- [ ] Video feed displays live
- [ ] Pose detection landmarks visible
- [ ] Backend processes frames (no lag)
- [ ] Frontend receives feedback
- [ ] Exercise tracking works
- [ ] Rep counting functional
- [ ] Real-time feedback displays

### System Resources
- [ ] CPU usage reasonable (<80%)
- [ ] Memory usage reasonable (<2GB)
- [ ] No crashes or freezes
- [ ] Both backend and frontend running
- [ ] No error messages in browser console (F12 to check)
- [ ] No error messages in terminal

---

## 🎯 SUCCESS CRITERIA

✅ Installation complete when:
- [ ] All Python packages installed
- [ ] All Node modules installed
- [ ] Backend starts without errors
- [ ] Frontend builds without errors
- [ ] App opens in browser
- [ ] Camera feed visible
- [ ] Poses detected in real-time
- [ ] Feedback appears on screen
- [ ] No critical error messages

---

## 🚨 IF SOMETHING FAILS

### Step 1: Identify Error
- [ ] Note the exact error message
- [ ] Check where it failed (pip? npm? backend? frontend?)
- [ ] Screenshot the error (optional)

### Step 2: Find Solution
- [ ] Search error in TROUBLESHOOTING.md
- [ ] Read INSTALLATION_REPORT.md for your issue type
- [ ] Try suggested fix

### Step 3: Retry
- [ ] Implement the fix
- [ ] Run the command again
- [ ] Verify it works

### Step 4: If Still Failing
- [ ] Try clean installation:
  ```powershell
  rm -r node_modules
  rm package-lock.json
  npm install --legacy-peer-deps --force
  ```
- [ ] Or completely reset:
  ```powershell
  rm -r node_modules package-lock.json env
  python -m venv env
  env\Scripts\activate
  python -m pip install mediapipe opencv-python imutils flask-cors matplotlib
  npm install --legacy-peer-deps
  ```

---

## ⏱️ TIME TRACKING

| Step | Estimated | Actual | Status |
|------|-----------|--------|--------|
| Navigate directory | 1 min | ___ | ☐ |
| Upgrade pip | 2 min | ___ | ☐ |
| Install mediapipe | 5 min | ___ | ☐ |
| Install opencv | 3 min | ___ | ☐ |
| Install imutils | 1 min | ___ | ☐ |
| Install flask-cors | 1 min | ___ | ☐ |
| Verify Python | 2 min | ___ | ☐ |
| Install npm modules | 5 min | ___ | ☐ |
| Verify npm | 1 min | ___ | ☐ |
| Test backend | 2 min | ___ | ☐ |
| Test frontend build | 2 min | ___ | ☐ |
| First run | 1 min | ___ | ☐ |
| **TOTAL** | **~26 min** | **___** | **☐** |

---

## 📝 NOTES

What went well:
```
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________
```

Issues encountered:
```
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________
```

Solutions applied:
```
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________
```

---

## ✨ COMPLETION STATUS

**Overall Progress:** _____% Complete

- [ ] Pre-installation checks passed
- [ ] Python packages installed
- [ ] Node modules installed
- [ ] Backend verified working
- [ ] Frontend verified working
- [ ] First run successful
- [ ] Camera access granted
- [ ] Poses detected
- [ ] Feedback working
- [ ] **READY TO USE!** ✅

---

## 🎉 NEXT STEPS (After Successful Installation)

1. [ ] Close/stop the app (Ctrl+C in both terminals)
2. [ ] Read QUICK_START.md for features
3. [ ] Restart with `npm run dev`
4. [ ] Try different exercises
5. [ ] Explore all features
6. [ ] Check progress tracking
7. [ ] Invite someone to test

---

## 📞 REFERENCE DOCUMENTS

- **README_FIRST.md** - Documentation index
- **SUMMARY.md** - Overview (10 key points)
- **QUICK_START.md** - Fast setup guide
- **INSTALLATION_REPORT.md** - Detailed breakdown
- **TROUBLESHOOTING.md** - Problem solving (50+ solutions)
- **PROJECT_ANALYSIS_REPORT.md** - Project deep dive
- **install.ps1** - Automatic installer
- **install.bat** - Automatic installer

---

**Checklist Version:** 1.0  
**Last Updated:** November 12, 2025  
**Intended User:** FITT Project Developers  
**Difficulty Level:** Easy (follow steps in order)  
**Success Rate:** 95%+ (if all steps followed)

---

## 🏁 SIGN OFF

Date installation completed: _______________

Time started: _____  |  Time finished: _____  |  Total time: _____

Installation successful: [ ] YES  [ ] NO

Notes:
```
_________________________________________________________________
_________________________________________________________________
```

---

**Installation Checklist Complete!** ✨

Print this page and check items as you complete them for easy tracking.
