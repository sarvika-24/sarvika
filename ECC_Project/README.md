# Elliptic Curve Cryptography (ECC) Using FPGA

## Project Overview
This project implements Elliptic Curve Cryptography (ECC) for message encryption and decryption using Verilog HDL.

The design was synthesized and implemented on a **Xilinx Zynq-7000 FPGA** using **Xilinx Vivado**. The input message is provided through DIP switches, and the output is verified using the LEDs available on the FPGA board.

## Technologies Used
- Verilog HDL
- Xilinx Vivado
- Zynq-7000 FPGA

## Project Modules
| Verilog File | Description |
|---|---|
| `encrypt.v` | Encryption module |
| `decrypt.v` | Decryption module |
| `scalar_mult.v` | Scalar multiplication |
| `p_addition.v` | Point addition |
| `double.v` | Point doubling |
| `inverse.v` | Inverse operation |
| `modulo.v` | Modulo operation |
| `multiply.v` | Multiplication |
| `xor.v` | XOR operation |
| `xor_ext.v` | Extended XOR operation |

## Implementation
1. Designed the ECC modules using Verilog HDL.
2. Synthesized the design using Xilinx Vivado.
3. Implemented the design on the Zynq-7000 FPGA.
4. Configured the FPGA using the generated bitstream.
5. Provided input through DIP switches and verified the output using LEDs.

## Key Learning Outcomes
- Verilog HDL-based digital design
- Modular hardware design
- FPGA synthesis and implementation
- Hardware-based cryptographic implementation

## Tools
Xilinx Vivado | Verilog HDL | Zynq-7000 FPGA
