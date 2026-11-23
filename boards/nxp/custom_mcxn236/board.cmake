# Copyright (c) 2026 IAR Systems AB
# SPDX-License-Identifier: Apache-2.0

board_runner_args(iar  "--device=MCXN236" "--driver=CMSIS DAP")
board_runner_args(jlink "--device=MCXN236" "--speed=4000")
board_runner_args(pyocd "--target=mcxn236")
board_runner_args(pyocd "--flash-opt=-O reset_type=hw")
board_runner_args(pyocd "--flash-opt=-O connect_mode=under-reset")

include(${ZEPHYR_BASE}/boards/common/iar.board.cmake)
include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)
include(${ZEPHYR_BASE}/boards/common/openocd.board.cmake)
include(${ZEPHYR_BASE}/boards/common/pyocd.board.cmake)
