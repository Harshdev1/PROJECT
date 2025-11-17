README — Setup, changes, and how to run (concise, step-by-step)
============================================================

Purpose
-------
This document summarizes, in plain language and with copy-paste PowerShell commands, everything I did to get this project working (client-side demo, backend fixes, and troubleshooting). It lists the technologies involved, exact file changes I made, how to run the quick client demo (recommended), and options to run the Python backend if you prefer server-side processing.

Quick summary (one-liner)
-------------------------
- The fastest working path is the client-side demo that runs in your browser and uses MediaPipe (JS) to access the webcam, show a timer, count reps, and give corrective advice. Run it by serving the `public/` folder and open `pose_demo.html`.

Files I added or changed
------------------------
- Added: `public/pose_demo.html` — a complete single-page client-side demo (MediaPipe JS). This is the immediate solution for camera + tracking + timer.
- Added: `stopwatch.py` — a small local shim so Python scripts referencing `stopwatch` won't crash when the external package wasn't installed.
- Updated: `setup.py` — small compatibility adjustments: a conditional site-packages preference for the project's `env/` (only when running Python 3.7) to avoid loading incompatible compiled wheels; plus other minor guards.

Technologies involved
---------------------
- Frontend client demo: MediaPipe (JS) via CDN, HTML5 canvas.
- Backend: Flask (Python), uses OpenCV, MediaPipe (Python), imutils, numpy, matplotlib (original project).
- Development tooling: Python virtual environments (venv), pip, Node.js / npm (project has a React frontend but `node_modules` may be missing in your copy).

Why we added a client-side demo
--------------------------------
- The original backend requires compiled Python wheels (mediapipe, numpy, opencv) that are version-sensitive. Your repo contains an `env/` virtualenv created for Python 3.7. Running that env with a different system Python caused binary import errors (numpy C-extension mismatch).
- To avoid lengthy, fragile native installs, I created `public/pose_demo.html` which runs entirely in the browser (no Python). It provides camera access, a timer, rep counting, and form advice right away.

How to run the client-side demo (recommended) — PowerShell commands
------------------------------------------------------------------
1) Open a PowerShell terminal in the project `public/` folder and start a local static server:

```powershell
cd "c:\Users\acer\Downloads\Fitt-A-Real-Time-Virtual-Gym-Trainer-and-Posture-Corrector-main\Fitt-A-Real-Time-Virtual-Gym-Trainer-and-Posture-Corrector-main\public"
python -m http.server 8001
# Server will serve files on http://127.0.0.1:8001/
```

2) Open the demo in your browser:

http://127.0.0.1:8001/pose_demo.html

3) Use it:
- Click ▶ Start and allow the browser to use your camera.
- Select the exercise from the dropdown (Left/Right Bicep Curl, Pushups, Plank).
- Timer and rep counter should start. The canvas displays landmarks and short advice messages.

Notes on camera permissions and browser
- Use a modern browser (Chrome, Edge, Firefox). When asked, allow camera permissions on the page.
- If the page cannot access the camera, check that no other app uses the camera and that the browser is allowed to use the camera in Windows Settings.

How to run the Python backend (optional / advanced)
-------------------------------------------------
If you want the original server-side behavior (Flask streaming processed frames to the frontend and producing result plots), you must run the backend under a Python interpreter that matches the binary wheel builds.

Two choices:

A) Use the repository `env/` venv (if it was created on your machine and is valid):

```powershell
# Run the server with the venv's python (path may vary). In this repo env the binary is available at:
env\bin\python setup.py
# OR on some Windows installs it might be env\Scripts\python.exe
```

Note: the repo `env/` in this project contains many compiled packages for Python 3.7. To successfully use it, run it with Python 3.7. If your system Python is different, either install Python 3.7 and run with that, or create a new venv matching your Python.

B) Create a fresh venv on your machine and install required packages (works if wheel compatibility exists for your Python version):

```powershell
# Create a short-path venv in the project (recommended to avoid long path issues on Windows)
python -m venv .venv
.venv\Scripts\python -m pip install --upgrade pip setuptools wheel
.venv\Scripts\python -m pip install numpy opencv-python imutils flask flask-cors
# mediapipe can be large and version-sensitive; install if you have a compatible Python
.venv\Scripts\python -m pip install mediapipe
# Then run the backend
.venv\Scripts\python setup.py
```

Important: mediapipe and numpy are compiled wheels — they must match your Python version (for example, many older project envs target Python 3.7). If you get import errors like "No module named 'numpy.core._multiarray_umath'", that indicates a binary/ABI mismatch. The safest path is to use the client demo or recreate the venv with the same Python version used to build the project's env.

What I tried while debugging (brief timeline)
--------------------------------------------
- Inspected `setup.py` and `PoseModule.py` to understand server endpoints and pose detection code.
- Attempted to start the Flask backend; initial error: ModuleNotFoundError for `stopwatch`.
- Installed a small local `stopwatch.py` shim to avoid that crash.
- Tried to run the repo `env` site-packages from system Python — encountered NumPy C-extension import errors because of Python-version mismatch.
- Created a short-path venv (`.venv` and `C:\fitt_venv`) and attempted installing dependencies. Installing mediapipe can take time and may fail if not matching the Python.
- Because of the fragility and time cost of rebuilding native packages, I implemented `public/pose_demo.html` (client-side) to provide immediate camera + tracking functionality.

Files to inspect (where I made edits)
------------------------------------
- `public/pose_demo.html`  (new) — client demo (open with local server)
- `stopwatch.py`            (new) — shim for missing dependency
- `setup.py`                (modified) — conditional site-packages injection and guards

Troubleshooting notes (common errors and fixes)
---------------------------------------------
- Browser shows "permission denied" or no camera:
  - Allow camera access when the browser prompts. If you previously blocked the camera, re-enable permissions for the site in browser settings.
  - Try a different browser.
- Python backend fails with numpy import errors:
  - These are compiled wheel/ABI issues. Use Python version matching the `env/` (often Python 3.7). Either install Python 3.7 and run with it, or recreate the venv with your system Python and reinstall packages.
- mediapipe install fails or hangs:
  - mediaPipe is large and may download many dependencies (jax, jaxlib, etc.). Use a fast internet connection and a compatible Python version. If you only want immediate camera tracking, use the client demo instead.

Next steps / recommendations
----------------------------
1. If you want a working, fast experience: use the client demo (`pose_demo.html`) — it runs fully in the browser and gives live pose detection, timer, rep counting and advice.
2. If you need the original server-based behavior (streaming frames from Flask and using Python-level logic): choose one of the backend options above (use the repo `env/` with Python 3.7 or recreate a clean venv). I can help automate either path and finalize installation.
3. If you want the demo integrated into the React frontend: I can convert `pose_demo.html` into a React component and wire it into `src/` so the app will use the browser-based tracker instead of waiting for the Python backend.

If you want me to continue
-------------------------
- Reply with one of these choices:
  - "client-only": expand the client demo (improve smoothing, UI, recording results) and integrate into the React app.
  - "fix-backend": I'll continue getting the Python backend working (I will need to install / use a matching Python version or rebuild wheels; this can take longer).
  - "both": do client-first (fast), then finish backend in parallel.

End — README_SETUP.md
