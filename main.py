import subprocess
import sys
import time
from pathlib import Path
from threading import Event, Lock, Thread

from pynput import keyboard

from cobot import CobotConfig, PositionStore, TowerBuilder, URRobot


# ============================================================
# KONFIGURACJA - DOPASUJ DO SWOJEGO STANOWISKA
# ============================================================

ROBOT_CONFIG = CobotConfig(
    model="UR7e",
    ip="10.20.3.22",
    script_port=30002,
    rtde_port=30004,
    timeout=3.0,
)

JOINT_SPEEDS = (0.30, 0.25, 0.22, 0.28, 0.24, 0.24)
CONTROL_FREQUENCY = 6
SPEED_DURATION = 0.30

BLOCK_SIZE = 0.058  # bok kostki 58 mm, w metrach
BLOCK_COUNT = 3
APPROACH_HEIGHT = 0.10
AUTO_VELOCITY = 0.05
AUTO_ACCELERATION = 0.20
GRIPPER_WIDTH = 52.0
GRIPPER_WIDTH_STEP = 1.0
PICKUP_AXIS = "x"  # x, y albo z; kierunek układu bazowego robota
PICKUP_DIRECTION = 1  # 1 albo -1; używane z PICKUP_AXIS

GRIPPER_MIN_WIDTH = 52.0
GRIPPER_MAX_WIDTH = 72.0
POSITIONS_PATH = Path(__file__).resolve().parent / "positions.json"


class GripperTerminal:
    """Uruchamia istniejący terminal i zachowuje jego komendy bez zmian."""

    def __init__(self):
        self.process = None
        self.lock = Lock()

    def start(self):
        if self.process:
            return
        terminal_path = Path(__file__).resolve().parent / "gripper_terminal.py"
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


class KeyboardController:
    def __init__(self, robot):
        self.robot = robot
        self.pressed_keys = set()
        self.lock = Lock()
        self.running = Event()
        self.enabled = Event()
        self.thread = None

    def start(self):
        self.running.set()
        self.enabled.set()
        self.thread = Thread(target=self._control_loop, daemon=True)
        self.thread.start()

    def set_enabled(self, enabled):
        if enabled:
            self.enabled.set()
        else:
            self.enabled.clear()
            with self.lock:
                self.pressed_keys.clear()
            self.robot.stopj()

    def stop(self):
        self.running.clear()
        self.set_enabled(False)
        if self.thread and self.thread.is_alive():
            self.thread.join(timeout=1)

    def press(self, key):
        if self.enabled.is_set():
            with self.lock:
                self.pressed_keys.add(key)

    def release(self, key):
        with self.lock:
            self.pressed_keys.discard(key)

    def _control_loop(self):
        delay = 1.0 / CONTROL_FREQUENCY
        while self.running.is_set():
            if self.enabled.is_set():
                velocity = self._calculate_velocity()
                if velocity is not None:
                    try:
                        self.robot.speedj(
                            joints=velocity,
                            acceleration=0.5,
                            duration=SPEED_DURATION,
                        )
                    except Exception as error:
                        print(f"[COBOT] Błąd ruchu: {error}")
                        self.running.clear()
                        break
            time.sleep(delay)

    def _calculate_velocity(self):
        with self.lock:
            keys = set(self.pressed_keys)
        joints = [0.0] * 6
        pairs = (("w", "s"), ("a", "d"), ("q", "e"),
                 ("r", "f"), ("t", "g"), ("y", "h"))
        for index, (positive, negative) in enumerate(pairs):
            if self._has_char(keys, positive):
                joints[index] += JOINT_SPEEDS[index]
            if self._has_char(keys, negative):
                joints[index] -= JOINT_SPEEDS[index]
        return None if all(value == 0.0 for value in joints) else joints

    @staticmethod
    def _has_char(keys, expected):
        return any(
            getattr(key, "char", None)
            and key.char.lower() == expected
            for key in keys
        )


def print_pose(name, pose):
    print(
        f"[POZYCJA] {name}: "
        f"X={pose.x:.4f} Y={pose.y:.4f} Z={pose.z:.4f} "
        f"RX={pose.rx:.4f} RY={pose.ry:.4f} RZ={pose.rz:.4f}"
    )


def print_help(block_count, pickup_axis, pickup_direction):
    print(
        f"""
============================================================
STEROWANIE UR7e I CHWYTAKIEM
============================================================
W/S A/D Q/E R/F T/G Y/H  ręczne sterowanie stawami
Przytrzymaj SPACE          tryb Freedrive; puść, aby go zakończyć
J                         GRAB z aktualną szerokością
K                         RELEASE
L                         ZERO
U/I                       zmiana szerokości
P                         zapisz pozycję chwytu pierwszej kostki
O                         zapisz pozycję odłożenia pierwszej kostki
1                         demonstracja wieży z {block_count} kostek 58 mm
SPACE                     zatrzymaj automatyzację, jeśli jest uruchomiona
ESC                       zatrzymaj robota i wyjdź

Punkt pobierania: kolejne kostki co 58 mm w osi {pickup_axis.upper()},
kierunek {pickup_direction:+d}. Punkt odkładania: wieża rośnie w osi Z.
Zapisz P w pozycji chwytu pierwszej kostki, O w pozycji odłożenia
pierwszej kostki. Punkty są zapisywane w positions.json.
============================================================
"""
    )


def main(
    block_count=BLOCK_COUNT,
    pickup_axis=PICKUP_AXIS,
    pickup_direction=PICKUP_DIRECTION,
):
    gripper_width = GRIPPER_WIDTH
    position_store = PositionStore(POSITIONS_PATH)
    stop_event = Event()
    automation_running = Event()
    freedrive_active = Event()
    automation_thread = None
    robot = URRobot(ROBOT_CONFIG)
    gripper = GripperTerminal()
    controller = KeyboardController(robot)

    def stop_automation():
        if automation_running.is_set():
            print("[AUTO] Zatrzymywanie...")
            stop_event.set()
            robot.stop_linear()

    def run_automation():
        nonlocal automation_thread
        try:
            positions = position_store.load()
            missing = {"pickup_base", "dropoff_base"} - set(positions)
            if missing:
                print(
                    "[AUTO] Brak pozycji: "
                    + ", ".join(sorted(missing))
                )
                return
            if pickup_axis not in ("x", "y", "z"):
                raise ValueError("PICKUP_AXIS musi być równy x, y albo z.")

            builder = TowerBuilder(
                robot=robot,
                gripper=gripper,
                positions=positions,
                stop_event=stop_event,
                block_size=BLOCK_SIZE,
                block_count=block_count,
                approach_height=APPROACH_HEIGHT,
                velocity=AUTO_VELOCITY,
                acceleration=AUTO_ACCELERATION,
                grip_width=gripper_width,
                pickup_axis=pickup_axis,
                pickup_direction=pickup_direction,
            )
            print("[AUTO] Rozpoczynam układanie wieży.")
            builder.run()
            print("[AUTO] Wieża gotowa.")
        except InterruptedError as error:
            print(f"[AUTO] {error}")
        except Exception as error:
            print(f"[AUTO] Błąd: {error}")
            stop_event.set()
            try:
                robot.stop_linear()
            except Exception:
                pass
        finally:
            automation_running.clear()
            stop_event.clear()
            controller.set_enabled(True)
            automation_thread = None

    def save_current_position(name):
        pose = robot.get_actual_tcp_pose()
        position_store.save(name, pose)
        print_pose(name, pose)
        print(f"[POZYCJA] Zapisano w {POSITIONS_PATH.name}.")

    def on_press(key):
        nonlocal gripper_width, automation_thread
        if key == keyboard.Key.esc:
            stop_automation()
            return False
        if key == keyboard.Key.space:
            if automation_running.is_set():
                stop_automation()
                return
            if not freedrive_active.is_set():
                controller.set_enabled(False)
                robot.freedrive_mode()
                freedrive_active.set()
                print("[COBOT] Freedrive włączony. Puść SPACE, aby zakończyć.")
            return
        try:
            char = key.char.lower()
        except AttributeError:
            char = None

        try:
            if char == "j":
                gripper.grab(gripper_width)
            elif char == "k":
                gripper.release()
            elif char == "l":
                gripper.zero()
            elif char == "u":
                gripper_width = max(
                    GRIPPER_MIN_WIDTH,
                    gripper_width - GRIPPER_WIDTH_STEP,
                )
                gripper.set_width(gripper_width)
            elif char == "i":
                gripper_width = min(
                    GRIPPER_MAX_WIDTH,
                    gripper_width + GRIPPER_WIDTH_STEP,
                )
                gripper.set_width(gripper_width)
            elif char == "p":
                save_current_position("pickup_base")
            elif char == "o":
                save_current_position("dropoff_base")
            elif char == "1":
                if automation_running.is_set():
                    print("[AUTO] Program już działa.")
                    return
                automation_running.set()
                stop_event.clear()
                controller.set_enabled(False)
                automation_thread = Thread(target=run_automation, daemon=True)
                automation_thread.start()
            else:
                controller.press(key)
        except Exception as error:
            print(f"[BŁĄD] {error}")

    def on_release(key):
        if key == keyboard.Key.space and freedrive_active.is_set():
            try:
                robot.end_freedrive_mode()
            except Exception as error:
                print(f"[COBOT] Nie można zakończyć Freedrive: {error}")
                return
            freedrive_active.clear()
            controller.set_enabled(True)
            print("[COBOT] Freedrive zakończony.")
        controller.release(key)

    try:
        print_help(block_count, pickup_axis, pickup_direction)
        robot.connect()
        gripper.start()
        controller.start()
        print(
            f"[INFO] Gotowy: {ROBOT_CONFIG.model} "
            f"{ROBOT_CONFIG.ip}:{ROBOT_CONFIG.script_port}"
        )
        with keyboard.Listener(on_press=on_press, on_release=on_release) as listener:
            listener.join()
    except (ConnectionError, RuntimeError, FileNotFoundError) as error:
        print(f"[BŁĄD] {error}")
    except KeyboardInterrupt:
        print("\n[INFO] Przerwano klawiaturą.")
    finally:
        stop_automation()
        if automation_thread and automation_thread.is_alive():
            automation_thread.join(timeout=2)
        if freedrive_active.is_set():
            try:
                robot.end_freedrive_mode()
            except Exception as error:
                print(f"[COBOT] Nie można zakończyć Freedrive: {error}")
            else:
                freedrive_active.clear()
        controller.stop()
        gripper.close()
        robot.disconnect()
        print("[INFO] Program zakończony.")


if __name__ == "__main__":
    main()
