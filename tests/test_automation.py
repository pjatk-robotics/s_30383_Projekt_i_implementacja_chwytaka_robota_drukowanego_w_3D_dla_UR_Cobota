import unittest

from cobot.automation import TowerBuilder
from cobot.ur import Pose


class FakeStopEvent:
    def is_set(self):
        return False

    def wait(self, _timeout):
        return False


class FakeRobot:
    def __init__(self):
        self.poses = []

    def movel(self, pose, acceleration, velocity):
        self.poses.append(pose)

    def stop_linear(self):
        raise AssertionError("Unexpected stop")


class FakeGripper:
    def __init__(self):
        self.grabbed_widths = []
        self.release_count = 0

    def grab(self, width):
        self.grabbed_widths.append(width)

    def release(self):
        self.release_count += 1


class TowerBuilderTests(unittest.TestCase):
    def test_builds_three_block_tower_using_58_mm_offsets(self):
        robot = FakeRobot()
        gripper = FakeGripper()
        pickup = Pose(0.4, 0.1, 0.2, 0.0, 0.0, 0.0)
        dropoff = Pose(0.5, 0.1, 0.3, 0.0, 0.0, 0.0)
        builder = TowerBuilder(
            robot=robot,
            gripper=gripper,
            positions={"pickup_base": pickup, "dropoff_base": dropoff},
            stop_event=FakeStopEvent(),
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
