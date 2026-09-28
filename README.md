# FPGA Three-Floor Elevator Controller

A Verilog elevator-control project for the **Nexys A7-100T FPGA**, with a finite-state machine (FSM), latched floor requests, a multiplexed seven-segment status display, door-status animations, and an emergency mode.

## Design at a glance

- **Inputs:** Ground, first-floor, and second-floor requests; emergency switch; reset.
- **FSM:** Six states: `GROUND`, `FIRST`, `SECOND`, `CLOSING`, `OPENING`, and `EMERGENCY`.
- **Timing:** A fast 100 MHz board clock captures floor requests; a divided clock drives the slower FSM transitions. The display multiplexer runs from the board clock.
- **Display:** Shows the current/requested floor in the idle floor states, text for closing/opening status, and an emergency message/indicator.
- **Emergency behavior:** The FSM enters `EMERGENCY` when the emergency input is asserted in the supported states; releasing it returns the machine to `GROUND`.

### Important implementation scope

The current checked-in `FSM.v` transitions through `CLOSING` and `OPENING` before moving to the requested floor state. **It does not currently model each intermediate floor as a separate movement step** (for example, a request from ground directly to the second floor does not pass through the `FIRST` state). The design's current floor/requested floor indications appear during idle floor states; animations occupy the display in the transition states.

This README describes the **checked-in code**. Any separately assembled external-button or breadboard-display configuration needs its corresponding wiring information and constraints documented before it can be reproduced from this repository.

## Hardware mapping in the committed constraints file

| Signal | Nexys A7 mapping |
| --- | --- |
| Ground request `g_f` | BTND |
| First-floor request `f_f` | BTNC |
| Second-floor request `s_f` | BTNU |
| Emergency `emerg_in` | SW3 |
| Reset | SW15 |
| Emergency indicator | Red LED17 |
| Status output | Onboard eight-digit seven-segment display |

For pin-level details, see [`elevator_cnstr.xdc`](elevator_cnstr.xdc). The constraints in this repository use the **board's onboard** buttons, switches and display.

## Repository files

| File | Purpose |
| --- | --- |
| [`FSM.v`](FSM.v) | Floor-request capture, state transitions, display values, and emergency behavior |
| [`FSM_TOP.v`](FSM_TOP.v) | Integrates the FSM, clock divider, and display driver |
| [`cntr_cntr_unit.v`](cntr_cntr_unit.v) | Clock divider for the slower state transitions |
| [`disp_hex_mux.v`](disp_hex_mux.v) | Eight-digit display multiplexing and character decoding |
| [`FSM_TB.v`](FSM_TB.v) | Simulation stimulus for floor requests, reset, and emergency input |
| [`elevator_cnstr.xdc`](elevator_cnstr.xdc) | Nexys A7 I/O constraints |

## How to examine the design

1. Open a Vivado project targeting the Nexys A7-100T.
2. Add the Verilog modules and `elevator_cnstr.xdc` as design sources/constraints.
3. Run behavioral simulation using `FSM_TB.v` as the testbench.
4. Review the state and display signals in the waveform viewer; the current testbench generates stimulus but does not contain automated pass/fail assertions.
5. Run synthesis and implementation and verify the board I/O mapping before programming hardware.

**Timing note:** The clock divider derives a nominal 1 Hz output from a 100 MHz input. It has no explicit reset or initial counter assignment; initialization and timing assumptions should be checked in simulation and on target hardware.

## What this project demonstrates

Verilog FSM design, request latching, clock division, display multiplexing, Vivado-based simulation/synthesis, and FPGA hardware interfacing.
