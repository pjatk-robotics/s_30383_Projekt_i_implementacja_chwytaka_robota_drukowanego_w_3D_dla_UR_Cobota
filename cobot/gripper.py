import subprocess
import sys
import time
from pathlib import Path
from threading import Lock

GRIPPER_MIN_WIDTH = 52.0
GRIPPER_MAX_WIDTH = 72.0


class GripperTerminal:
    """Uruchamia istniejący terminal i zachowuje jego komendy bez zmian."""

    def __init__(self):
        self.process = None
        self.lock = Lock()

    def start(self):
        if self.process:
            return
        terminal_path = Path(__file__).resolve().parents[1] / "gripper_terminal.py"
        if not terminal_path.exists():
            raise FileNotFoundError(f"Nie znaleziono pliku: {terminal_path}")
        self.process = subprocess.Popen(
            [sys.executable, str(terminal_path)],
            stdin=subprocess.PIPE,
            text=True,
        )
        time.sleep(2)

    def send(self, command):
        if not self.process or not self.process.stdin:
            raise RuntimeError("Terminal chwytaka nie jest uruchomiony.")
        with self.lock:
            try:
                self.process.stdin.write(command + "\n")
                self.process.stdin.flush()
            except (BrokenPipeError, OSError) as error:
                raise RuntimeError("Nie można wysłać komendy do chwytaka.") from error
        print(f"[CHWYTAK] {command}")

    def set_width(self, width):
        self.send(f"WIDTH {self._validate_width(width):g}")

    def grab(self, width):
        self.send(f"GRAB {self._validate_width(width):g}")

    def release(self):
        self.send("RELEASE")

    def zero(self):
        self.send("ZERO")

    def close(self):
        if not self.process:
            return
        try:
            self.zero()
            time.sleep(0.2)
            self.send("exit")
            self.process.wait(timeout=3)
        except Exception:
            self.process.kill()
        finally:
            self.process = None
            print("[CHWYTAK] Terminal zamknięty.")

    @staticmethod
    def _validate_width(width):
        width = float(width)
        if not GRIPPER_MIN_WIDTH <= width <= GRIPPER_MAX_WIDTH:
            raise ValueError(
                f"Szerokość chwytaka musi być w zakresie "
                f"{GRIPPER_MIN_WIDTH:g}-{GRIPPER_MAX_WIDTH:g} mm."
            )
        return width
