# ⚡ FPGA Running LED Controller Using Verilog HDL

<p align="center">
  <img src="https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge&logo=verilog" />
  <img src="https://img.shields.io/badge/FPGA-Basys%203-00599C?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Tool-Xilinx%20Vivado-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Clock-100%20MHz-green?style=for-the-badge" />
</p>

<p align="center">
  <b>A 16-bit LED Pattern Generator implemented on the Digilent Basys 3 FPGA board.</b>
</p>

---

## 📌 Project Overview

Designed and implemented a **16-bit FPGA Running LED Controller** using Verilog HDL on the **Basys 3 FPGA development board**.

The system generates four different LED patterns using a case statement. Two DIP switches select the operating mode, while a push button provides reset functionality.

## 🛠️ Hardware & Tools

| Component | Specification |
|---|---|
| 🔹 FPGA Board | Digilent Basys 3 |
| ⏱️ Clock Frequency | 100 MHz |
| 💻 HDL | Verilog |
| 🔧 Development Tool | Xilinx Vivado |
| 💡 Output | 16 onboard LEDs |
| 🎚️ Inputs | 2 DIP switches |
| 🔘 Reset | Push button |

## 🎮 Operating Modes

The two DIP switches control four different LED operations.

| Switches | Operating Mode | Function |
|:---:|---|---|
| `00` | ➡️ Right Shift | Single LED moves right |
| `01` | ⬅️ Left Shift | Single LED moves left |
| `10` | 🔄 Alternate Pattern | Alternate LEDs turn ON and OFF |
| `11` | ✨ Blinking | All LEDs blink together |


## 🏗️ System Architecture

```mermaid
flowchart TD
    A["100 MHz Clock"] --> B["Clock Divider"]
    B --> C["LED Pattern Controller"]
    D["DIP Switches SW[1:0]"] --> E["Case Statement"]
    E --> C
    F["Reset Push Button"] --> C
    C --> G["16-bit LED Output"]
    G --> H["Basys 3 FPGA LEDs"]
```

## ✨ Key Features

- ⚡ Four selectable LED operating modes
- 💡 16-bit LED pattern generation
- 🎚️ DIP switch-based mode selection
- 🔘 Push-button reset to turn OFF all LEDs
- ⏱️ Clock divider for visible LED movement
- 🔄 Sequential LED shifting and pattern generation
- 🧩 Case statement-based control logic

## 🎓 Learning Outcomes

- Verilog HDL coding and simulation
- Sequential circuit design
- Clock division and counter implementation
- Case statement-based control logic
- FPGA synthesis and implementation using Vivado
- Hardware interfacing with switches, push buttons and LEDs

## 🚀 Future Improvements

- Adjustable LED shifting speed
- Additional LED patterns and effects
- Seven-segment display integration
- User-controlled speed selection

---

<p align="center">
  <b>⚡ Designed and Implemented as an FPGA-Based Digital Design Project ⚡</b>
</p>

<p align="center">
  <i>Exploring Digital Design | Verilog HDL | FPGA Development</i>
</p>
