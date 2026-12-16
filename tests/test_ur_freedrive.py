import unittest
from unittest.mock import patch

from cobot.config import CobotConfig
from cobot.ur import URRobot


class URRobotFreedriveTests(unittest.TestCase):
    def setUp(self):
        self.robot = URRobot(CobotConfig(model="UR7e", ip="127.0.0.1"))

    def test_freedrive_methods_send_matching_urscript_commands(self):
        with patch.object(self.robot, "send_program") as send_program:
            self.robot.freedrive_mode()
            self.robot.end_freedrive_mode()

        self.assertEqual(
            [call.args[0] for call in send_program.call_args_list],
            ["freedrive_mode()", "end_freedrive_mode()"],
        )


if __name__ == "__main__":
    unittest.main()
