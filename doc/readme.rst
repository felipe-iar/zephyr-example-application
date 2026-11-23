.. _Zephyr Semaphores:
  https://docs.zephyrproject.org/latest/kernel/services/synchronization/semaphores.html

.. _IAR STM32F429II-ACA:
  https://docs.zephyrproject.org/latest/boards/iar/stm32f429ii_aca/doc/index.html

.. _ST Nucleo C562RE:
  https://docs.zephyrproject.org/latest/boards/st/nucleo_c562re/doc/index.html

.. _Renesas EK-RA4L1:
  https://docs.zephyrproject.org/latest/boards/renesas/ek_ra4l1/doc/index.html

.. _NXP FRDM-MCXN236:
  https://docs.zephyrproject.org/latest/boards/nxp/frdm_mcxn236/doc/index.html

Overview
========

This example demonstrates spawning multiple
:external+zephyr:ref:`threads_v2`
using :c:func:`K_THREAD_DEFINE`. It spawns up to five threads.
Each thread is then defined at compile time using K_THREAD_DEFINE.

The first four threads control an LED using a custom driver named blink.

- ``blink0()`` controls ``blink0_led`` and has a 100ms sleep cycle,
- ``blink1()`` controls ``blink1_led`` and has a 200ms sleep cycle,
- ``blink2()`` controls ``blink2_led`` and has a 300ms sleep cycle, and
- ``blink3()`` controls ``blink3_led`` and has a 400ms sleep cycle.

Each thread relies on the use of
:external+zephyr:ref:`semaphores_v2`
for proper thread synchronization.

Note that a multi-threaded application does not strictly require a ``main()`` function.

The last thread controls a button using a custom driver named custom_button.

- ``button()`` controls ``custom_button_0``

The button thread uses :c:func:`printk()` to print a message when the button is pushed.

.. code-block:: none

  Button was pressed

IAR C-SPY RTOS Awareness plugin
===============================

The project builds with 
:external+zephyr:ref:`tracing`
enabled by default, instrumenting the kernel, so that the IAR C-SPY RTOS Awareness
plugin for Zephyr can actively track and monitor thread activity during a debug session.

Requirements
============

The IAR Zephyr Example Application was designed to run with simplified custom Device Tree Specifications originating from the following Zephyr supported boards, with their respective custom names:

- `IAR STM32F429II-ACA`_ board, customized to `custom_aca`,
- `ST Nucleo C562RE`_ board, custommized to `custom_c562re`,
- `Renesas EK-RA4L1`_ board, customized to `custom_ra4l1`, and
- `NXP FRDM-MCXN236`_ board, customized to `custom_mcxn236`.

Alternatively, a overlay can be created for supported Zephyr boards
under ``app/boards``. The board must have two or more LEDs and
one button connected via GPIO pins.

