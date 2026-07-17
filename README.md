# LOL-DOUBLE Stream Cipher

Hardware implementation of the **LOL-DOUBLE Stream Cipher** using **Verilog HDL**, designed, simulated, synthesized, and verified in **Xilinx Vivado**.

---

## Project Overview

This project presents the RTL implementation of the **LOL-DOUBLE Stream Cipher**, a high-throughput symmetric encryption algorithm designed for secure communication systems. The design was implemented in **Verilog HDL** and verified through functional simulation, synthesis, and gate-level simulation using **Xilinx Vivado**.

The architecture integrates multiple cryptographic modules to generate secure keystream blocks while maintaining high throughput and hardware efficiency.

---

## Features

- RTL implementation in Verilog HDL
- Modular hardware architecture
- Functional Simulation
- RTL Synthesis
- Gate-Level Simulation
- FPGA-compatible design
- Structural top-level integration
- High-throughput keystream generation

---

## Design Flow

```
Specification
      │
      ▼
RTL Design (Verilog)
      │
      ▼
Functional Simulation
      │
      ▼
RTL Synthesis
      │
      ▼
Gate-Level Simulation
      │
      ▼
Timing Verification
```

---

## Project Structure

```
LOL-DOUBLE-Stream-Cipher
│
├── rtl/
│   ├── aes_round.v
│   ├── lambda.v
│   ├── sigma.v
│   ├── lfsr_double.v
│   ├── nfsr_double.v
│   ├── fsm_double.v
│   ├── keystream_gen.v
│   ├── init_controller.v
│   ├── lol2_double_top.v
│   └── ...
│
├── tb/
│   ├── tb_lol2_double_top.v
│   └── ...
│
├── docs/
│
└── README.md
```

---

## Major Modules

| Module | Function |
|---------|----------|
| AES Round | AES round transformation |
| LFSR | Linear Feedback Shift Register |
| NFSR | Nonlinear Feedback Shift Register |
| FSM | Finite State Machine controller |
| Lambda | Linear diffusion layer |
| Sigma | Nonlinear transformation |
| Initialization Controller | Cipher initialization |
| Keystream Generator | Generates encrypted keystream |
| Top Module | Complete stream cipher integration |

---

## Verification

The complete design was verified through:

- Functional Simulation
- RTL Verification
- RTL Synthesis
- Gate-Level Simulation

All verification stages completed successfully.

---

## Development Tools

- Verilog HDL
- Xilinx Vivado
- FPGA Design Flow

---

## Applications

- Secure Communication
- Hardware Cryptography
- Embedded Security
- FPGA-based Cryptographic Accelerators
- High-Speed Stream Encryption

---

## Author

**Parthavi N R**

Electronics and Communication Engineering

PES University
