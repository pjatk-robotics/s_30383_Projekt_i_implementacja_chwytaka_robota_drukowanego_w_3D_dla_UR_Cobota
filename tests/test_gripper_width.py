import unittest

from cobot.gripper import GRIPPER_MAX_WIDTH, GRIPPER_MIN_WIDTH, GripperTerminal


class GripperWidthTests(unittest.TestCase):
    def test_accepts_configured_width_limits(self):
        self.assertEqual(GRIPPER_MIN_WIDTH, 52.0)
        self.assertEqual(GRIPPER_MAX_WIDTH, 72.0)
        self.assertEqual(GripperTerminal._validate_width(52.0), 52.0)
        self.assertEqual(GripperTerminal._validate_width(72.0), 72.0)

    def test_rejects_widths_outside_configured_limits(self):
        with self.assertRaises(ValueError):
            GripperTerminal._validate_width(GRIPPER_MIN_WIDTH - 0.1)
        with self.assertRaises(ValueError):
            GripperTerminal._validate_width(GRIPPER_MAX_WIDTH + 0.1)


if __name__ == "__main__":
    unittest.main()
