import time
from threading import Event, Lock, Thread

JOINT_SPEEDS = (0.30, 0.25, 0.22, 0.28, 0.24, 0.24)
CONTROL_FREQUENCY = 6
SPEED_DURATION = 0.30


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
