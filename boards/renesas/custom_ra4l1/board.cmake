# Copyright (c) 2026 IAR Systems AB
# SPDX-License-Identifier: Apache-2.0

board_runner_args(iar  "--device=R7FA4L1BD" "--driver=J-Link/J-Trace")
board_runner_args(jlink "--device=R7FA4L1BD")
board_runner_args(pyocd "--target=R7FA4L1BD")

include(${ZEPHYR_BASE}/boards/common/iar.board.cmake)
include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)
include(${ZEPHYR_BASE}/boards/common/pyocd.board.cmake)
