# Touchscreen Interface – Project 4

Digital systems project developed using Verilog and Intel Quartus Prime.

## Overview

This project implements a serial communication interface between an FPGA and the ADC controller of a touchscreen.

The system reads the X and Y coordinates of touch events and displays them on six 7-segment displays.

## Features

- Serial communication with the touchscreen ADC.
- 12-bit X and Y coordinate acquisition.
- Finite State Machine (FSM) for communication control.
- Clock divider for serial communication.
- Configurable counters for timing and control.
- Hexadecimal coordinate display using six 7-segment displays.
- 0.5-second delay between acquisition cycles.
- Hardware verification using SignalTap.

## Project Structure

```text
P4/
│
├── src/
│   ├── ADC_CONTROL.v
│   ├── ADC_DCLK_GEN.v
│   ├── ADC_DIN.v
│   ├── ADC_DOUT.v
│   ├── counter.v
│   ├── deco.v
│   ├── FSM.v
│   └── p4.v
│
├── sim/
│   ├── tb_Touch_Control.v
│   ├── MFB.v
│   └── models/
│       └── EMULE_ADC.vo
│
├── docs/
│   ├── Project_4_Report.pdf
│   └── evidencias/
│
├── signaltap/
│
├── Touch_Control.qpf
├── Touch_Control.qsf
├── .gitignore
└── README.md
```

## Simulation and Verification

The project includes a testbench to verify the serial communication and coordinate acquisition.

The testbench covers three scenarios:

1. Single communication with fixed coordinates.
2. Three consecutive communications with fixed coordinates.
3. Three consecutive communications with random coordinates.

The simulation files are located in the `sim/` directory and are intended to be executed using ModelSim.

**Note:** `EMULE_ADC.vo` is a precompiled ADC simulation model. Its original Verilog source (`EMULE_ADC.v`) is not available.

## Implementation

- **FPGA Family:** Intel Cyclone IV
- **FPGA Device:** EP4CE115F29C7
- **System Clock:** 50 MHz
- **Serial Clock:** Approximately 70 kHz
- **Design Software:** Intel Quartus Prime 17.1
- **Simulation:** ModelSim Intel FPGA Edition 10.5b
- **HDL:** Verilog
- **Top-Level Entity:** `p4`

## Hardware Verification

The design was programmed onto the FPGA development board and tested using the physical touchscreen.

SignalTap was used to monitor the internal communication signals and verify the timing of the serial interface.

The acquired X and Y coordinates were displayed in hexadecimal format on the six 7-segment displays.

## Documentation

The complete technical report is available in [`docs/Project_4_Report.pdf`](docs/Project_4_Report.pdf).

The report includes:
- Serial interface design and module descriptions.
- Simulation waveforms and test cases.
- SignalTap captures.
- FPGA implementation and hardware verification.
- Design improvements and timing considerations.

## Authors

- **Diego Alonso Romera**   [GitHub Profile](https://github.com/di0603)
- **Adrián Rubio Hervás**   [GitHub Profile](https://github.com/adriantel)

Universitat Politècnica de València (UPV)