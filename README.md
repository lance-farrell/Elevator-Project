# FPGA-Based 3-Floor Elevator Control System

## Overview
This repository contains the Verilog hardware description, testbenches, and documentation for a multi-floor elevator control system. The design was synthesized and verified on a Nexys A7-100T FPGA board. 

The system utilizes a dual-clock architecture to ensure highly responsive user inputs. It manages floor prioritization, custom 7-segment display animations, and an emergency override protocol.

## Key Hardware Features
* **Dual-Clock Domain Logic:** Utilizes the native 100MHz system clock to instantly capture and latch asynchronous user button presses, while a custom clock divider scales the clock down to 1Hz to drive the mechanical state transitions.
* **Robust State Machine:** A 6-state Moore/Mealy hybrid FSM (`GROUND`, `FIRST`, `SECOND`, `CLOSING`, `OPENING`, `EMERGENCY`) that enforces proper door animations before allowing vertical movement.
* **Alphanumeric Multiplexing:** A custom display that rapidly cycles through all 8 digits of the board's 7-segment display, converting standard hexadecimal inputs into custom alphanumeric characters to display standard floor tracking alongside messages like `C L O S`, `O P E n`, and `P L S  H E L P`.

## Hardware Mapping (Nexys A7-100T)
* **Floor Requests:** Mapped to physical push buttons (BTND, BTNC, BTNU).
* **Emergency Override:** Mapped to Switch 3 (SW3).
* **System Reset:** Mapped to Switch 15 (SW15).
* **Outputs:** 8-Digit 7-Segment Display and Red LED indicator (LED17) for the emergency state.

## Repository Structure
* `FSM_TOP.v` - The top-level module linking the state machine, display multiplexer, and clock divider.
* `FSM.v` - The core elevator logic and state transition handler.
* `disp_hex_mux.v` - The 7-segment display driver and alphanumeric decoder.
* `cntr_cntr_unit.v` - The 100MHz to 1Hz clock divider.
* `FSM_TB.v` - The simulation testbench for verifying timing and state priorities.
* `elevator_cnstr.xdc` - The physical constraint file mapping the logic to the Nexys A7 board.

## Project Documentation
For a breakdown of the theoretical hardware implementation, state transition diagrams, and testing methodology, please review the [Final Project Report](ho2033_he4031_ECE2060.pdf) included in this repository.
