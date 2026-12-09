# Elliptic Curve Cryptography (ECC) Using Verilog HDL

## Project Overview
This project focuses on implementing Elliptic Curve Cryptography (ECC) for message encryption and decryption using Verilog HDL.

The design was developed and simulated using **ModelSim**. The functionality of the encryption and decryption modules was verified through RTL simulation and waveform analysis. The project was limited to software-based simulation and was not implemented on physical FPGA hardware.

## Technologies Used
- Verilog HDL
- ModelSim
- RTL Simulation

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
2. Developed individual modules for elliptic curve arithmetic operations.
3. Integrated the modules for encryption and decryption.
4. Compiled and simulated the Verilog design using ModelSim.
5. Verified the functionality through simulation waveforms and output analysis.

## Key Learning Outcomes
- Verilog HDL-based digital design
- Modular RTL design
- Understanding of Elliptic Curve Cryptography
- Cryptographic arithmetic operations
- RTL simulation and functional verification

## Tools
ModelSim | Verilog HDL
