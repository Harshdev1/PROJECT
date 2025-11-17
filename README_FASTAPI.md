# FastAPI Quick Run (shim)

This repository includes a small FastAPI shim (`fastapi_app.py`) that serves the existing client demo in `public/` and exposes a placeholder `/api/analyze` endpoint.

Quick steps (Windows PowerShell):

1. Create and activate a fresh virtual environment (recommended):

```powershell
python -m venv .venv
# PowerShell activation
.\.venv\Scripts\Activate.ps1
# Or CMD: .venv\Scripts\activate.bat
```

2. Install the minimal requirements:

```powershell
pip install -r requirements-fastapi.txt
```

3. Run the FastAPI shim:

```powershell
python fastapi_app.py
```

4. Open the client demo in your browser:

- http://127.0.0.1:8000/public/pose_demo.html

Notes:
- The `/api/analyze` endpoint is a placeholder to make it easy to wire server-side analysis later. It accepts JSON with the shape `{ "landmarks": [[x,y,z], ...], "exercise": "squat" }`.
- The project contains a prebuilt `env/` virtual environment targeted at Python 3.7. For a reliable server-side run use a fresh venv and install the packages shown above.