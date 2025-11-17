"""Small local Stopwatch shim used by the project.

This provides the minimal interface used by `setup.py` so we don't need to
install the external `stopwatch` package into the current Python environment.
It implements start/stop and a string representation showing elapsed seconds.
"""
from time import time

class Stopwatch:
    def __init__(self):
        self._start = time()
        self._stopped = False
        self._end = None

    def start(self):
        if self._stopped:
            self._start = time()
            self._stopped = False
            self._end = None

    def stop(self):
        if not self._stopped:
            self._end = time()
            self._stopped = True

    def elapsed(self):
        if self._stopped and self._end is not None:
            return self._end - self._start
        return time() - self._start

    def __str__(self):
        return f"{self.elapsed():.2f}s"
