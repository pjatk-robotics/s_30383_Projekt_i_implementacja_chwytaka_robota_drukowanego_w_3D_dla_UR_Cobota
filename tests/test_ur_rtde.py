import struct
import unittest
from unittest.mock import patch

from cobot.config import CobotConfig
from cobot.exceptions import CobotConnectionError
from cobot.ur import Pose, URRobot


class FakeRTDESocket:
    def __init__(self):
        self.sent = []

    def __enter__(self):
        return self

    def __exit__(self, _exc_type, _exc_value, _traceback):
        return False

    def sendall(self, data):
        self.sent.append(data)


class URRobotRTDETests(unittest.TestCase):
    def setUp(self):
        self.robot = URRobot(CobotConfig(model="UR7e", ip="127.0.0.1"))
        self.rtde = FakeRTDESocket()

    def test_accepts_rtde_v2_boolean_success_response(self):
        with patch.object(
            self.robot,
            "_read_rtde_packet",
            return_value=(b"V", b"\x01"),
        ):
            self.robot._rtde_request_protocol_v2(self.rtde)

        self.assertEqual(
            self.rtde.sent,
            [self.robot._rtde_packet(b"\x56", b"\x00\x02")],
        )

    def test_rejects_rtde_v2_boolean_failure_response(self):
        with patch.object(
            self.robot,
            "_read_rtde_packet",
            return_value=(b"V", b"\x00"),
        ):
            with self.assertRaises(CobotConnectionError):
                self.robot._rtde_request_protocol_v2(self.rtde)

    def test_accepts_output_setup_response_with_output_packet_type(self):
        response = b"\x03VECTOR6D"
        with patch.object(
            self.robot,
            "_read_rtde_packet",
            return_value=(b"O", response),
        ):
            recipe_id = self.robot._rtde_setup_outputs(self.rtde)

        self.assertEqual(recipe_id, 3)
        self.assertEqual(
            self.rtde.sent,
            [
                self.robot._rtde_packet(
                    b"\x4F",
                    struct.pack(">d", 10.0) + b"actual_TCP_pose",
                )
            ],
        )

    def test_reads_pose_from_rtde_data_package(self):
        pose_values = (0.1, 0.2, 0.3, 0.4, 0.5, 0.6)
        payload = b"\x07" + struct.pack(">6d", *pose_values)
        with (
            patch("cobot.ur.socket.create_connection", return_value=self.rtde),
            patch.object(self.robot, "_rtde_request_protocol_v2"),
            patch.object(self.robot, "_rtde_setup_outputs", return_value=7),
            patch.object(self.robot, "_rtde_start"),
            patch.object(
                self.robot,
                "_read_rtde_packet",
                return_value=(b"U", payload),
            ),
        ):
            pose = self.robot.get_actual_tcp_pose()

        self.assertEqual(pose, Pose(*pose_values))

    def test_rejects_rtde_start_boolean_failure_response(self):
        with patch.object(
            self.robot,
            "_read_rtde_packet",
            return_value=(b"S", b"\x00"),
        ):
            with self.assertRaises(CobotConnectionError):
                self.robot._rtde_start(self.rtde)


if __name__ == "__main__":
    unittest.main()
