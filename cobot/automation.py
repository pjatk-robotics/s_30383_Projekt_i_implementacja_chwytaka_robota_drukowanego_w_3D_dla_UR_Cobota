import json
import math
from pathlib import Path

from .ur import Pose


class PositionStore:
    def __init__(self, path):
        self.path = Path(path)

    def load(self):
        if not self.path.exists():
            return {}
        with self.path.open("r", encoding="utf-8") as file:
            data = json.load(file)
        return {
            name: Pose(**pose)
            for name, pose in data.items()
            if name in ("pickup_base", "dropoff_base")
        }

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
            self._move(pickup_target)
            self.gripper.grab(self.grip_width)
            self._move(pickup_approach)
            self._move(place_approach)
            self._move(place_target)
            self.gripper.release()
            self._move(place_approach)

    def _move(self, pose):
        self._check_stop()
        self.robot.movel(
            pose,
            acceleration=self.acceleration,
            velocity=self.velocity,
        )
        distance = math.sqrt(
            (pose.x - getattr(self, "_last_x", pose.x)) ** 2
            + (pose.y - getattr(self, "_last_y", pose.y)) ** 2
            + (pose.z - getattr(self, "_last_z", pose.z)) ** 2
        )
        self._last_x, self._last_y, self._last_z = pose.x, pose.y, pose.z
        if self.stop_event.wait(max(0.25, distance / self.velocity + 0.25)):
            self.robot.stop_linear()
            raise InterruptedError("Automatyzacja zatrzymana.")

    def _check_stop(self):
        if self.stop_event.is_set():
            self.robot.stop_linear()
            raise InterruptedError("Automatyzacja zatrzymana.")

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
