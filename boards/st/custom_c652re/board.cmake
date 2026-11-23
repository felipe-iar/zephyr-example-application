# Copyright (c) 2026 IAR Systems AB
# SPDX-License-Identifier: Apache-2.0

# Defaults to the on-board ST-Link
board_runner_args(iar "--device=STM32C562RE" "--driver=ST-LINK")
# Change to the IAR I-jet (default) whenever necessary
#board_runner_args(iar "--device=STM32C562RE")

board_runner_args(jlink "--device=STM32C562RE" "--speed=4000")
board_runner_args(pyocd "--target=stm32c562ret6")

include(${ZEPHYR_BASE}/boards/common/iar.board.cmake)
include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)
include(${ZEPHYR_BASE}/boards/common/openocd.board.cmake)
include(${ZEPHYR_BASE}/boards/common/pyocd.board.cmake)
