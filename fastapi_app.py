import uvicorn
from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel
from typing import List, Optional


class Landmarks(BaseModel):
    landmarks: List[List[float]] = []
    exercise: Optional[str] = None


app = FastAPI(title="FITT FastAPI shim")

# Serve the existing `public/` folder so `pose_demo.html` is reachable at
# http://127.0.0.1:8000/public/pose_demo.html
app.mount("/public", StaticFiles(directory="public"), name="public")


@app.get("/health")
async def health():
    return {"status": "ok"}


@app.post("/api/analyze")
async def analyze(data: Landmarks):
    # Placeholder implementation — the project already includes a working
    # client-side demo (`public/pose_demo.html`). This endpoint accepts a JSON
    # payload and returns a simple placeholder response so you can integrate a
    # server-based analyzer later.
    return {
        "exercise": data.exercise,
        "reps": 0,
        "advice": "Placeholder response — use client-side demo for live tracking",
    }


if __name__ == "__main__":
    # Run with the system Python: install requirements-fastapi.txt first.
    uvicorn.run("fastapi_app:app", host="127.0.0.1", port=8000, log_level="info")
