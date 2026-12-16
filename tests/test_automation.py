import math
import unittest
from unittest.mock import patch

from cobot.automation import TowerBuilder
from cobot.ur import Pose


class FakeStopEvent:
    def __init__(self):
        self.waits = []

    def is_set(self):
        return False

    def wait(self, timeout):
        self.waits.append(timeout)
        return False


class FakeRobot:
    def __init__(self, current_pose=None):
        self.poses = []
        self.current_pose = current_pose or Pose(
            0.0, 0.0, 0.0, 0.0, 0.0, 0.0
        )

    def get_actual_tcp_pose(self):
        return self.current_pose

    def movel(self, pose, acceleration, velocity):
        self.poses.append(pose)
        self.current_pose = pose

    def stop_linear(self):
        raise AssertionError("Unexpected stop")


class NonMovingRobot(FakeRobot):
    def movel(self, pose, acceleration, velocity):
        self.poses.append(pose)

    def stop_linear(self):
        self.stopped = True


class FakeGripper:
    def __init__(self):
        self.grabbed_widths = []
        self.release_count = 0
        self.actions = []

    def grab(self, width):
        self.grabbed_widths.append(width)
        self.actions.append("grab")

    def release(self):
        self.release_count += 1
        self.actions.append("release")


class TowerBuilderTests(unittest.TestCase):
    def test_builds_three_block_tower_using_58_mm_offsets(self):
        robot = FakeRobot()
        gripper = FakeGripper()
        stop_event = FakeStopEvent()
        pickup = Pose(0.4, 0.1, 0.2, 0.0, 0.0, 0.0)
        dropoff = Pose(0.5, 0.1, 0.3, 0.0, 0.0, 0.0)
        builder = TowerBuilder(
            robot=robot,
            gripper=gripper,
            positions={"pickup_base": pickup, "dropoff_base": dropoff},
            stop_event=stop_event,
            block_size=0.058,
            block_count=3,
            approach_height=0.1,
            velocity=0.05,
            acceleration=0.2,
            grip_width=58.0,
            pickup_axis="x",
        )

        builder.run()

        pickup_contacts = robot.poses[1::6]
        placement_contacts = robot.poses[4::6]
        for actual, expected in zip(
            (pose.x for pose in pickup_contacts),
            (0.4, 0.458, 0.516),
        ):
            self.assertAlmostEqual(actual, expected)
        for actual, expected in zip(
            (pose.z for pose in placement_contacts),
            (0.3, 0.358, 0.416),
        ):
            self.assertAlmostEqual(actual, expected)
        self.assertEqual(len(gripper.grabbed_widths), 3)
        self.assertEqual(gripper.grabbed_widths, [58.0, 58.0, 58.0])
        self.assertEqual(gripper.release_count, 6)
        self.assertEqual(
            gripper.actions,
            ["release", "grab", "release"] * 3,
        )
        self.assertGreater(stop_event.waits[0], 0.25)

    def test_stops_if_robot_does_not_reach_first_approach_point(self):
        robot = NonMovingRobot()
        robot.stopped = False
        builder = TowerBuilder(
            robot=robot,
            gripper=FakeGripper(),
            positions={
                "pickup_base": Pose(0.4, 0.1, 0.2, 0.0, 0.0, 0.0),
                "dropoff_base": Pose(0.5, 0.1, 0.3, 0.0, 0.0, 0.0),
            },
            stop_event=FakeStopEvent(),
            block_size=0.058,
            block_count=1,
            approach_height=0.1,
            velocity=0.05,
            acceleration=0.2,
            grip_width=56.0,
            pickup_axis="x",
        )

        with patch("cobot.automation.ARRIVAL_TIMEOUT", 0.0):
            with self.assertRaisesRegex(RuntimeError, "nie osiągnął punktu"):
                builder.run()

        self.assertEqual(len(robot.poses), 1)
        self.assertTrue(robot.stopped)

    def test_does_not_add_rotation_vector_difference_to_move_delay(self):
        robot = FakeRobot()
        stop_event = FakeStopEvent()
        builder = TowerBuilder(
            robot=robot,
            gripper=FakeGripper(),
            positions={
                "pickup_base": Pose(0.0, 0.0, 0.0, 1.0, 0.0, 0.0),
                "dropoff_base": Pose(0.4, 0.0, 0.0, 1.0, 0.0, 0.0),
            },
            stop_event=stop_event,
            block_size=0.058,
            block_count=1,
            approach_height=0.1,
            velocity=0.05,
            acceleration=0.2,
            grip_width=56.0,
            pickup_axis="x",
        )

        builder.run()

        self.assertLess(stop_event.waits[0], 3.0)

    def test_requires_position_to_be_within_ten_millimeters(self):
        target = Pose(0.0, 0.0, 0.0, 0.0, 0.0, 0.0)

        self.assertTrue(
            TowerBuilder._is_pose_reached(
                Pose(0.009, 0.0, 0.0, 0.0, 0.0, 0.0),
                target,
            )
        )
        self.assertFalse(
            TowerBuilder._is_pose_reached(
                Pose(0.011, 0.0, 0.0, 0.0, 0.0, 0.0),
                target,
            )
        )

    def test_accepts_equivalent_rotation_vectors(self):
        self.assertLess(
            TowerBuilder._orientation_distance(
                Pose(0.0, 0.0, math.pi, 0.0, 0.0, 0.0),
                Pose(0.0, 0.0, -math.pi, 0.0, 0.0, 0.0),
            ),
            1e-9,
        )

    def test_rejects_non_positive_block_count(self):
        with self.assertRaises(ValueError):
            TowerBuilder(
                robot=FakeRobot(),
                gripper=FakeGripper(),
                positions={},
                stop_event=FakeStopEvent(),
                block_size=0.058,
                block_count=0,
                approach_height=0.1,
                velocity=0.05,
                acceleration=0.2,
                grip_width=56.0,
                pickup_axis="x",
            )

    def test_picks_blocks_from_top_of_vertical_stack_downward(self):
        robot = FakeRobot()
        builder = TowerBuilder(
            robot=robot,
            gripper=FakeGripper(),
            positions={
                "pickup_base": Pose(0.4, 0.1, 0.3, 0.0, 0.0, 0.0),
                "dropoff_base": Pose(0.5, 0.1, 0.2, 0.0, 0.0, 0.0),
            },
            stop_event=FakeStopEvent(),
            block_size=0.058,
            block_count=3,
            approach_height=0.1,
            velocity=0.05,
            acceleration=0.2,
            grip_width=58.0,
            pickup_axis="z",
            pickup_direction=-1,
        )

        builder.run()

        pickup_contacts = robot.poses[1::6]
        for actual, expected in zip(
            (pose.z for pose in pickup_contacts),
            (0.3, 0.242, 0.184),
        ):
            self.assertAlmostEqual(actual, expected)

    def test_rejects_invalid_pickup_direction(self):
        with self.assertRaises(ValueError):
            TowerBuilder(
                robot=FakeRobot(),
                gripper=FakeGripper(),
                positions={},
                stop_event=FakeStopEvent(),
                block_size=0.058,
                block_count=1,
                approach_height=0.1,
                velocity=0.05,
                acceleration=0.2,
                grip_width=56.0,
                pickup_axis="z",
                pickup_direction=0,
            )


if __name__ == "__main__":
    unittest.main()
