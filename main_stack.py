"""Program for picking blocks from a vertical source stack and building a tower."""

from main import main


BLOCK_COUNT = 3


if __name__ == "__main__":
    main(
        block_count=BLOCK_COUNT,
        pickup_axis="z",
        pickup_direction=-1,
    )
