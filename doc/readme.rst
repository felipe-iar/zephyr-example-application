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

.. _project configuration:
   https://github.com/iarsystems/zephyr-example-application/blob/main/app/prj.conf

.. _app/boards:
   https://github.com/iarsystems/zephyr-example-application/blob/main/app/boards

Overview
========
This example shows how to build a multi-threaded Zephyr application that is ready for real custom hardware. It demonstrates the use of :c:func:`K_THREAD_DEFINE()` to create up to five :external+zephyr:ref:`threads_v2` at compile time.

- The first four threads each control an LED through a simple custom driver called ``blink``.
 
  - ``blink0()`` controls ``blink0_led``, 100 ms period  
  - ``blink1()`` controls ``blink1_led``, 200 ms period  
  - ``blink2()`` controls ``blink2_led``, 300 ms period  
  - ``blink3()`` controls ``blink3_led``, 400 ms period

- The fifth thread monitors a button through a custom driver called ``custom_button`` and prints a message when the button is pressed:

.. code-block:: none

  Button was pressed

All threads use Zephyr :external+zephyr:ref:`semaphores_v2` for clean synchronization.  
Note that a multi-threaded Zephyr application does not strictly require a c:func:`main` function.

IAR C-SPY RTOS Awareness plugin
===============================

Zephyr :external+zephyr:ref:`tracing` is enabled by default in the `project configuration`_. 

The options that instrument the kernel are:

.. code-block:: cfg

  # IAR C-SPY RTOS Awareness plugin for Zephyr
  CONFIG_TRACING=y
  ## Enable thread visualization
  CONFIG_DEBUG_THREAD_INFO=y
  ## Enable Mutexes and Semaphores visualization
  CONFIG_TRACING_OBJECT_TRACKING=y

so that the **IAR C-SPY RTOS Awareness** plugin can automatically track and display the following dynamic information:

  - Threads
    - Name, Priority, State, and Stack Usage
  - Semaphores
    - Count, and Limit
  - Mutexes
    - Owning thread, Lock count, and the Owner's original priority

.. figure:: threads.png
   :align: center
   :alt: IAR C-SPY RTOS Awareness Plugin for Zephyr
   :width: 100%

These views are accessible from the IAR Embedded Workbench during an active debugging session, in which the plugin will populate the IDE main menu with a "Zephyr" entry.

IAR C-SPY Terminal I/O
======================

Zephyr printouts made with :c:func:`printk` can be seen in runtime, via the Terminal I/O window, accessible through the menu View, Terminal I/O.

Getting Started with Custom Boards
==================================

The example is intentionally built around simplified custom Device Tree Specifications derived from several popular vendor boards. The boards have been renamed to make the "custom board" workflow obvious:

.. list-table::
   :header-rows: 1
   :widths: 40 30

   * - Original board
     - Custom name
   * - `IAR STM32F429II-ACA`_
     - ``custom_aca``
   * - `ST Nucleo C562RE`_
     - ``custom_c562re``
   * - `Renesas EK-RA4L1`_
     - ``custom_ra4l1``
   * - `NXP FRDM-MCXN236`_
     - ``custom_mcxn236``

These custom Device Trees contain only the LEDs and button needed by the example, so you can focus on the application logic instead of board-specific complexity.

You can also create your own overlay under `app/boards`_ for any other Zephyr-supported board that has at least two LEDs and one button connected via GPIO.
