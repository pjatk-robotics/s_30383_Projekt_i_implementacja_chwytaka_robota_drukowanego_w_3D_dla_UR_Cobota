import json
import math
import time
from pathlib import Path

from .ur import Pose

GRIPPER_SETTLE_TIME = 1.0
POSITION_REACHED_TOLERANCE = 0.01
ORIENTATION_REACHED_TOLERANCE = 0.05
ARRIVAL_TIMEOUT = 5.0
ARRIVAL_POLL_INTERVAL = 0.2


class PositionStore:
    def __init__(self, path):
        self.path = Path(path)

    def load(self):
        if not self.path.exists():
            return {}
        with self.path.open("r", encoding="utf-8") as file:
            data = json.load(file)
        positions = {}
        for name, pose_data in data.items():
            if name not in ("pickup_base", "dropoff_base"):
                continue
            pose = Pose(**pose_data)
            distance_from_base = math.sqrt(
                pose.x ** 2 + pose.y ** 2 + pose.z ** 2
            )
            if distance_from_base > 2.0:
                raise ValueError(
                    f"Pozycja {name} jest dalej niż 2 m od podstawy robota. "
                    "Sprawdź, czy współrzędne XYZ podano w metrach."
                )
            positions[name] = pose
        return positions

    def save(self, name, pose):
        positions = {}
        if self.path.exists():
            positions = self.load()
        positions[name] = pose
        serializable = {
            key: {
                "x": value.x,
                "y": value.y,
                "z": value.z,
                "rx": value.rx,
                "ry": value.ry,
                "rz": value.rz,
            }
            for key, value in positions.items()
        }
        with self.path.open("w", encoding="utf-8") as file:
            json.dump(serializable, file, indent=2)
            file.write("\n")


class TowerBuilder:
    def __init__(
        self,
        robot,
        gripper,
        positions,
        stop_event,
        block_size,
        block_count,
        approach_height,
        velocity,
        acceleration,
        grip_width,
        pickup_axis,
        pickup_direction=1,
    ):
        if not math.isfinite(block_size) or block_size <= 0:
            raise ValueError("Wymiar bloczka musi być większy od zera.")
        if (
            not isinstance(block_count, int)
            or isinstance(block_count, bool)
            or block_count <= 0
        ):
            raise ValueError("Liczba bloczków musi być dodatnią liczbą całkowitą.")
        if not math.isfinite(approach_height) or approach_height <= 0:
            raise ValueError("Wysokość podejścia musi być większa od zera.")
        if pickup_axis not in ("x", "y", "z"):
            raise ValueError("Oś pobierania musi być równa x, y albo z.")
        if (
            not isinstance(pickup_direction, int)
            or isinstance(pickup_direction, bool)
            or pickup_direction not in (-1, 1)
        ):
            raise ValueError("Kierunek pobierania musi wynosić -1 albo 1.")

        self.robot = robot
        self.gripper = gripper
        self.positions = positions
        self.stop_event = stop_event
        self.block_size = block_size
        self.block_count = block_count
        self.approach_height = approach_height
        self.velocity = velocity
        self.acceleration = acceleration
        self.grip_width = grip_width
        self.pickup_axis = pickup_axis
        self.pickup_direction = pickup_direction

    def run(self):
        pickup = self.positions["pickup_base"]
        dropoff = self.positions["dropoff_base"]
        current_pose = self.robot.get_actual_tcp_pose()
        self._last_x = current_pose.x
        self._last_y = current_pose.y
        self._last_z = current_pose.z

        for index in range(self.block_count):
            self._check_stop()
            pickup_target = self._offset(
                pickup,
                **{
                    self.pickup_axis:
                        self.block_size * index * self.pickup_direction
                },
            )
            place_target = self._offset(
                dropoff,
                z=self.block_size * index,
            )
            pickup_approach = self._offset(
                pickup_target,
                z=self.approach_height,
            )
            place_approach = self._offset(
                place_target,
                z=self.approach_height,
            )

            self._move(pickup_approach)
            self.gripper.release()
            self._wait_for_gripper()
            self._move(pickup_target)
            self.gripper.grab(self.grip_width)
            self._wait_for_gripper()
            self._move(pickup_approach)
            self._move(place_approach)
            self._move(place_target)
            self.gripper.release()
            self._wait_for_gripper()
            self._move(place_approach)

    def _wait_for_gripper(self):
        if self.stop_event.wait(GRIPPER_SETTLE_TIME):
            raise InterruptedError("Automatyzacja zatrzymana.")

    def _move(self, pose):
        self._check_stop()
        linear_distance = math.sqrt(
            (pose.x - self._last_x) ** 2
            + (pose.y - self._last_y) ** 2
            + (pose.z - self._last_z) ** 2
        )
        self.robot.movel(
            pose,
            acceleration=self.acceleration,
            velocity=self.velocity,
        )
        self._last_x, self._last_y, self._last_z = pose.x, pose.y, pose.z
        duration = max(0.1, linear_distance / self.velocity)
        if self.stop_event.wait(duration):
            self.robot.stop_linear()
            raise InterruptedError("Automatyzacja zatrzymana.")

        deadline = time.monotonic() + ARRIVAL_TIMEOUT
        while True:
            actual_pose = self.robot.get_actual_tcp_pose()
            if self.stop_event.is_set():
                self.robot.stop_linear()
                raise InterruptedError("Automatyzacja zatrzymana.")
            if self._is_pose_reached(actual_pose, pose):
                return

            remaining = deadline - time.monotonic()
            if remaining <= 0:
                self.robot.stop_linear()
                raise RuntimeError(
                    "Robot nie osiągnął punktu ruchu w "
                    f"{ARRIVAL_TIMEOUT:g} s. "
                    f"Cel XYZ=({pose.x:.4f}, {pose.y:.4f}, {pose.z:.4f}) m; "
                    f"odczyt XYZ=({actual_pose.x:.4f}, "
                    f"{actual_pose.y:.4f}, {actual_pose.z:.4f}) m."
                )
            if self.stop_event.wait(min(ARRIVAL_POLL_INTERVAL, remaining)):
                self.robot.stop_linear()
                raise InterruptedError("Automatyzacja zatrzymana.")

    def _check_stop(self):
        if self.stop_event.is_set():
            self.robot.stop_linear()
            raise InterruptedError("Automatyzacja zatrzymana.")

    @staticmethod
    def _is_pose_reached(actual_pose, target_pose):
        linear_error = math.sqrt(
            (actual_pose.x - target_pose.x) ** 2
            + (actual_pose.y - target_pose.y) ** 2
            + (actual_pose.z - target_pose.z) ** 2
        )
        return (
            linear_error <= POSITION_REACHED_TOLERANCE
            and TowerBuilder._orientation_distance(
                actual_pose, target_pose
            ) <= ORIENTATION_REACHED_TOLERANCE
        )

    @staticmethod
    def _orientation_distance(first, second):
        """Return the shortest angle between two rotation-vector poses."""

        def quaternion(pose):
            angle = math.sqrt(pose.rx ** 2 + pose.ry ** 2 + pose.rz ** 2)
            if angle < 1e-12:
                return 1.0, 0.0, 0.0, 0.0
            scale = math.sin(angle / 2.0) / angle
            return (
                math.cos(angle / 2.0),
                pose.rx * scale,
                pose.ry * scale,
                pose.rz * scale,
            )

        first_w, first_x, first_y, first_z = quaternion(first)
        second_w, second_x, second_y, second_z = quaternion(second)
        relative_w = (
            first_w * second_w
            + first_x * second_x
            + first_y * second_y
            + first_z * second_z
        )
        relative_x = (
            first_w * second_x
            - second_w * first_x
            - first_y * second_z
            + first_z * second_y
        )
        relative_y = (
            first_w * second_y
            - second_w * first_y
            - first_z * second_x
            + first_x * second_z
        )
        relative_z = (
            first_w * second_z
            - second_w * first_z
            - first_x * second_y
            + first_y * second_x
        )
        vector_length = math.sqrt(
            relative_x ** 2 + relative_y ** 2 + relative_z ** 2
        )
        return 2.0 * math.atan2(vector_length, abs(relative_w))

    @staticmethod
    def _offset(pose, x=0.0, y=0.0, z=0.0):
        return Pose(
            pose.x + x,
            pose.y + y,
            pose.z + z,
            pose.rx,
            pose.ry,
            pose.rz,
        )
