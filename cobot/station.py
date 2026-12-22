from threading import Event, Thread

from .automation import PositionStore, TowerBuilder
from .gripper import GRIPPER_MAX_WIDTH, GRIPPER_MIN_WIDTH, GripperTerminal
from .manual import KeyboardController
from .ur import URRobot

APPROACH_HEIGHT = 0.10  # m
AUTO_VELOCITY = 0.05  # m/s
AUTO_ACCELERATION = 0.20  # m/s²
GRIPPER_WIDTH_STEP = 1.0  # mm


def print_pose(name, pose):
    print(
        f"[POZYCJA] {name}: "
        f"X={pose.x:.4f} Y={pose.y:.4f} Z={pose.z:.4f} "
        f"RX={pose.rx:.4f} RY={pose.ry:.4f} RZ={pose.rz:.4f}"
    )


def print_help(model, block_count, block_size, pickup_axis, pickup_direction):
    print(
        f"""
============================================================
STEROWANIE {model} I CHWYTAKIEM
============================================================
W/S A/D Q/E R/F T/G Y/H  ręczne sterowanie stawami
Przytrzymaj SPACE          tryb Freedrive; puść, aby go zakończyć
J                         GRAB z aktualną szerokością
K                         RELEASE
L                         ZERO
U/I                       zmiana szerokości
P                         zapisz pozycję chwytu pierwszej kostki
O                         zapisz pozycję odłożenia pierwszej kostki
1                         demonstracja wieży z {block_count} kostek {block_size * 1000:g} mm
SPACE                     zatrzymaj automatyzację, jeśli jest uruchomiona
ESC                       zatrzymaj robota i wyjdź

Punkt pobierania: kolejne kostki co {block_size * 1000:g} mm w osi {pickup_axis.upper()},
kierunek {pickup_direction:+d}. Punkt odkładania: wieża rośnie w osi Z.
Zapisz P w pozycji chwytu pierwszej kostki, O w pozycji odłożenia
pierwszej kostki. Punkty są zapisywane w positions.json.
============================================================
"""
    )


def run_station(
    config,
    positions_path,
    *,
    block_count=3,
    block_size=0.058,
    pickup_axis="x",
    pickup_direction=1,
):
    """Uruchamia obsługę stanowiska. Wymiary kostek podaje się w metrach."""
    from pynput import keyboard

    gripper_width = GRIPPER_MIN_WIDTH
    position_store = PositionStore(positions_path)
    stop_event = Event()
    automation_running = Event()
    freedrive_active = Event()
    automation_thread = None
    robot = URRobot(config)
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

            builder = TowerBuilder(
                robot=robot,
                gripper=gripper,
                positions=positions,
                stop_event=stop_event,
                block_size=block_size,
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
        print(f"[POZYCJA] Zapisano w {positions_path.name}.")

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
        print_help(config.model, block_count, block_size, pickup_axis, pickup_direction)
        robot.connect()
        gripper.start()
        controller.start()
        print(
            f"[INFO] Gotowy: {config.model} "
            f"{config.ip}:{config.script_port}"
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
