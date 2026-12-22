from pathlib import Path

from cobot import CobotConfig, run_station


def main(block_count=3, pickup_axis="x", pickup_direction=1):
    robot = CobotConfig(model="UR7e", ip="10.20.3.22")
    run_station(
        robot,
        Path(__file__).resolve().with_name("positions.json"),
        block_size=0.058,  # m
        block_count=block_count,
        pickup_axis=pickup_axis,
        pickup_direction=pickup_direction,
    )


if __name__ == "__main__":
    main()
