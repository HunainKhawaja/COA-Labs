<h1 align="center">Computer Organization & Architecture</h1>

<h3 align="center">Laboratory Projects | Fall 2026</h3>

<p align="center">
  <strong>Verilog HDL · RISC-V Assembly · Digital Logic · Processor Design</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Verilog-HDL-315D88?style=flat-square" />
  <img src="https://img.shields.io/badge/RISC--V-Assembly-633D93?style=flat-square" />
  <img src="https://img.shields.io/badge/Labs-09-087F72?style=flat-square" />
  <img src="https://img.shields.io/badge/Final_Project-RV32I-B45B14?style=flat-square" />
  <img src="https://img.shields.io/badge/Semester-Fall_2026-34495E?style=flat-square" />
</p>

<p align="center">
  <a href="#lab-index">Lab Index</a> •
  <a href="#final-project">Final Project</a> •
  <a href="#simulation">Simulation</a> •
  <a href="#author">Author</a>
</p>

---

## Overview

This repository contains laboratory exercises and the final project completed as part of the **Computer Organization & Architecture (COA)** course at FAST-NUCES, Islamabad.

The coursework progresses from fundamental digital logic circuits and Verilog HDL modeling to RISC-V assembly programming and the implementation of a 32-bit single-cycle processor.

### Learning Objectives

- Design and implement digital logic circuits using Verilog HDL.
- Understand the RISC-V instruction set architecture.
- Develop and simulate individual processor components.
- Implement processor datapath and control logic.
- Verify hardware functionality using simulation and testbenches.

---

## Lab Index

| Lab | Topic | Key Concepts |
|:---:|:---|:---|
| [01](./Lab_01/) | Digital Logic Fundamentals | Logic gates, gate-level and dataflow modeling |
| [02](./Lab_02/) | Combinational Circuits | Half/full adders, decoders and multiplexers |
| [03](./Lab_03/) | Behavioral Verilog | 4-bit adder-subtractor and logic selection |
| [04](./Lab_04/) | RISC-V Fundamentals | Arithmetic, logical and memory instructions |
| [05](./Lab_05/) | Control Flow in RISC-V | Branching, jumps and conditional instructions |
| [06](./Lab_06/) | RISC-V Procedures | Procedure calls, stack operations and Fibonacci |
| [07](./Lab_07/) | Arithmetic Logic Unit | ALU design, arithmetic operations and testbenches |
| [08](./Lab_08/) | Program Counter & Instruction Memory | Address sequencing and instruction fetching |
| [09](./Lab_09/) | Register File Design | Register selection, decoding and data operations |
| [Final](./RV32_Processor_Final/) | **Single-Cycle RISC-V Processor** | **Datapath, control unit and processor verification** |

---

## Final Project

<h2 align="center">RV32I Single-Cycle RISC-V Processor</h2>

<p align="center">
  <img src="https://img.shields.io/badge/Architecture-RISC--V-00599C?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Data_Width-32_Bit-00897B?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Design-Single_Cycle-7B1FA2?style=for-the-badge" />
</p>

<p align="center">
  <a href="./RV32_Processor_Final/"><strong>View Project</strong></a> •
  <a href="./RV32_Processor_Final/rv32_processor.v"><strong>Source Code</strong></a> •
  <a href="./RV32_Processor_Final/tb_cpu.v"><strong>Testbench</strong></a>
</p>

The final project implements a 32-bit single-cycle RISC-V processor in Verilog HDL, supporting a subset of the RV32I instruction set.

The processor integrates instruction fetching, decoding, execution, memory access and register writeback within a single clock cycle.

### Processor Specifications

| Specification | Details |
|:---|:---|
| Architecture | RISC-V |
| Instruction Set | RV32I Subset |
| Data Width | 32-bit |
| Processor Design | Single-Cycle |
| General-Purpose Registers | 32 |
| Instruction Memory | 4 KiB |
| Data Memory | 4 KiB |
| Hardware Description Language | Verilog HDL |
| Simulation Environment | ModelSim |

### Processor Components

| Module | Description |
|:---|:---|
| [Program Counter](./RV32_Processor_Final/program_counter.v) | Maintains the current instruction address |
| [Instruction Memory](./RV32_Processor_Final/instruction_memory.v) | Stores and fetches program instructions |
| [Register File](./RV32_Processor_Final/register_file.v) | Implements 32 integer registers |
| [Immediate Generator](./RV32_Processor_Final/immediate_generator.v) | Generates immediate values for different instruction formats |
| [Arithmetic Logic Unit](./RV32_Processor_Final/alu.v) | Performs arithmetic, logical and shift operations |
| [Branch Comparator](./RV32_Processor_Final/branch_comparator.v) | Evaluates signed and unsigned branch conditions |
| [Control Unit](./RV32_Processor_Final/control_unit.v) | Decodes instructions and generates control signals |
| [Data Memory](./RV32_Processor_Final/data_memory.v) | Handles load and store operations |
| [RV32 Processor](./RV32_Processor_Final/rv32_processor.v) | Integrates the processor datapath and control logic |
| [Testbench](./RV32_Processor_Final/tb_cpu.v) | Verifies processor functionality |
| [Program HEX](./RV32_Processor_Final/program.hex) | Contains machine code for processor testing |

### Supported Instructions

| Instruction Category | Instructions |
|:---|:---|
| Arithmetic | ADD, SUB, ADDI |
| Logical | AND, OR, XOR, ANDI, ORI, XORI |
| Shift | SLL, SRL, SRA, SLLI, SRLI, SRAI |
| Comparison | SLT, SLTU, SLTI, SLTIU |
| Load | LB, LH, LW, LBU, LHU |
| Store | SB, SH, SW |
| Branch | BEQ, BNE, BLT, BGE, BLTU, BGEU |
| Jump | JAL, JALR |
| Upper Immediate | LUI, AUIPC |

---

## Simulation

The processor includes a self-checking Verilog testbench for functional verification.

### Running the Processor in ModelSim

1. Open ModelSim.
2. Set the working directory to `RV32_Processor_Final`.
3. Ensure that `program.hex` is available in the working directory.
4. Execute the following commands in the Transcript window.

```tcl
vlib work
vlog *.v
vsim work.tb_cpu
run -all
```

### Verification Coverage

- 55 clock cycles of execution monitoring
- All 32 general-purpose registers
- Selected data memory locations
- Final program counter value
- Arithmetic and logical operations
- Load and store operations
- Branch and jump execution

### Expected Simulation Output

```text
PASS: CPU, 32 registers, data memory and final PC match.
```

---

## Tools & Technologies

| Technology | Purpose |
|:---|:---|
| **Verilog HDL** | Digital circuit design and hardware modeling |
| **ModelSim** | Functional simulation and waveform analysis |
| **RISC-V Assembly** | Low-level processor programming |
| **Venus Simulator** | RISC-V instruction execution |
| **Logisim** | Digital logic design and circuit simulation |

---

## Repository Structure

```text
COA-Labs/
│
├── Lab_01/
├── Lab_02/
├── Lab_03/
├── Lab_04/
├── Lab_05/
├── Lab_06/
├── Lab_07/
├── Lab_08/
├── Lab_09/
│
├── RV32_Processor_Final/
│   ├── alu.v
│   ├── branch_comparator.v
│   ├── control_unit.v
│   ├── data_memory.v
│   ├── immediate_generator.v
│   ├── instruction_memory.v
│   ├── program_counter.v
│   ├── register_file.v
│   ├── rv32_processor.v
│   ├── tb_cpu.v
│   └── program.hex
│
├── EXTRACTION_NOTES.md
└── README.md
```

---

## Author

<h3 align="center">Hunain Khawaja</h3>

<p align="center">
  <strong>BS Computer Engineering</strong><br>
  FAST — National University of Computer and Emerging Sciences<br>
  Islamabad, Pakistan
</p>

<p align="center">
  <a href="https://github.com/HunainKhawaja">
    <img src="https://img.shields.io/badge/GitHub-HunainKhawaja-181717?style=for-the-badge&logo=github&logoColor=white" />
  </a>
</p>

---

<p align="center">
  <sub>Computer Organization & Architecture | Fall 2026 | FAST-NUCES</sub>
</p>
