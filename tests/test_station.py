import runpy
import unittest
from unittest.mock import patch

from cobot.terminal import validate_command


class StationTests(unittest.TestCase):
    @patch("cobot.run_station")
    def test_launchers(self, run_station):
        for module, axis, direction in (("main", "x", 1), ("main_stack", "z", -1)):
            with self.subTest(module=module):
                run_station.reset_mock()
                runpy.run_module(module, run_name="__main__")
                run_station.assert_called_once()
                config, path = run_station.call_args.args
                self.assertEqual(config.model, "UR7e")
                self.assertEqual(path.name, "positions.json")
                self.assertEqual(run_station.call_args.kwargs, dict(
                    block_size=0.058, block_count=3,
                    pickup_axis=axis, pickup_direction=direction,
                ))

    @patch("builtins.print")
    def test_terminal_width_limits(self, _print):
        for command in ("WIDTH", "GRAB"):
            for width in (52, 72):
                self.assertTrue(validate_command(f"{command} {width}"))
            for width in (51.9, 72.1, "nan", "abc"):
                self.assertFalse(validate_command(f"{command} {width}"))
        self.assertTrue(validate_command("GRAB"))
        self.assertFalse(validate_command("WIDTH"))
