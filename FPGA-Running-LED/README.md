# FPGA Running LED Controller Using Verilog HDL

\<p align="center">   \*\*16-Bit LED Pattern Generator on Basys 3 FPGA\*\* \</p>

## Project Overview

Designed and implemented a 16-bit FPGA Running LED Controller using Verilog HDL on the Basys 3 FPGA development board.

The system generates different LED patterns using a case statement. Two DIP switches select the operating mode, while a push button provides reset functionality.

## Hardware and Tools

- **FPGA Board:** Digilent Basys 3
- **Clock Frequency:** 100 MHz
- **HDL:** Verilog
- **Development Tool:** Xilinx Vivado
- **Output:** 16 onboard LEDs
- **Inputs:** 2 DIP switches and 1 reset push button

## Operating Modes

| DIP Switches | Mode              | Description                    |
| ------------ | ----------------- | ------------------------------ |
| 00           | Right Shift       | Single LED moves right         |
| 01           | Left Shift        | Single LED moves left          |
| 10           | Alternate Pattern | Alternate LEDs turn ON and OFF |
| 11           | Blinking          | All LEDs blink together        |

## System Architecture

100 MHz Clock → Clock Divider → LED Pattern Controller → 16 LEDs

DIP Switches → Mode Selection using Case Statement

Push Button → Reset Control

## Key Features

- Four selectable LED operating modes
- 16-bit LED pattern generation
- Switch-controlled pattern selection
- Push-button reset to turn OFF all LEDs
- Clock divider for visible LED movement

## Project Structure

```text
FPGA-Running-LED/
├── README.md
├── src/
│   └── running_led.v
├── testbench/
│   └── running_led_tb.v
└── constraints/
    └── basys3.xdc
```

## Learning Outcomes

- Verilog HDL coding
- Sequential circuit design
- Clock division and counters
- Case statement-based control logic
- FPGA synthesis and implementation

## Future Improvements

- Adjustable LED shifting speed
- Additional LED patterns
- Seven-segment display integration

---

**Designed and implemented as an FPGA-based digital design project.**
