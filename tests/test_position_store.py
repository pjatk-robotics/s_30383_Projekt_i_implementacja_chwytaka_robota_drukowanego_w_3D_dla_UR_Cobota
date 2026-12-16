import json
import tempfile
import unittest
from pathlib import Path

from cobot.automation import PositionStore


class PositionStoreTests(unittest.TestCase):
    def test_rejects_millimeter_values_as_robot_targets(self):
        positions = {
            "pickup_base": {
                "x": -41.95,
                "y": -675.38,
                "z": -442.37,
                "rx": 0.082,
                "ry": -3.113,
                "rz": -0.044,
            }
        }
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "positions.json"
            path.write_text(json.dumps(positions), encoding="utf-8")

            with self.assertRaisesRegex(ValueError, "podano w metrach"):
                PositionStore(path).load()


if __name__ == "__main__":
    unittest.main()
