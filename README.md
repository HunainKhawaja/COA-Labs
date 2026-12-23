<h1 align="center">Computer Organization &amp; Architecture</h1>
<p align="center"><strong>Laboratory Projects &nbsp;|&nbsp; Fall 2026</strong></p>
<p align="center">
  <img src="https://img.shields.io/badge/Verilog-HDL-315D88" alt="Verilog HDL">
  <img src="https://img.shields.io/badge/RISC--V-Assembly-633D93" alt="RISC-V Assembly">
  <img src="https://img.shields.io/badge/Labs-09-087F72" alt="9 labs">
  <img src="https://img.shields.io/badge/Final_Project-RV32I-B45B14" alt="RV32I final project">
</p>
<p align="center">
  <a href="#lab-index">Lab index</a> &nbsp;·&nbsp;
  <a href="./RV32_Processor_Final/">Processor source</a> &nbsp;·&nbsp;
  <a href="#run-the-simulation">Run the simulation</a>
</p>The nine labs progress from logic gates and Verilog modules to RISC-V assembly and processor design. The final project connects the ALU, program counter, instruction memory and register file in a single-cycle processor.
Lab Index
Lab	Topic	Key Concepts
[01](./Lab_01/)	Digital Logic Fundamentals	Logic gates, gate-level and dataflow modeling
[02](./Lab_02/)	Combinational Circuits	Half/full adders, decoders and multiplexers
[03](./Lab_03/)	Behavioral Verilog	4-bit adder-subtractor and logic selection
[04](./Lab_04/)	RISC-V Fundamentals	Arithmetic, logical and memory instructions
[05](./Lab_05/)	Control Flow in RISC-V	Branching, jumps and conditional instructions
[06](./Lab_06/)	RISC-V Procedures	Procedure calls, stack operations and Fibonacci
[07](./Lab_07/)	Arithmetic Logic Unit	ALU design, arithmetic operations and testbenches
[08](./Lab_08/)	Program Counter & Instruction Memory	Address sequencing and instruction fetching
[09](./Lab_09/)	Register File Design	Register selection, decoding and data operations
[Final](./RV32_Processor_Final/)	Single-Cycle RISC-V Processor	RV32I datapath, control logic and verification
Final Project · Single-Cycle RISC-V Processor
[Processor](./RV32_Processor_Final/rv32_processor.v) · [Control unit](./RV32_Processor_Final/control_unit.v) · [Testbench](./RV32_Processor_Final/tb_cpu.v) · [Test program](./RV32_Processor_Final/program.hex)

The 32-bit Verilog design executes a subset of RV32I instructions in one clock cycle per instruction. It uses separate 4 KiB instruction and data memories, 32 integer registers and a hardwired zero register (x0).
Component	Role
[Program counter](./RV32_Processor_Final/program_counter.v) and [instruction memory](./RV32_Processor_Final/instruction_memory.v)	Fetch the instruction at the current PC. The next address is either PC + 4 or a branch or jump target.
[Register file](./RV32_Processor_Final/register_file.v) and [immediate generator](./RV32_Processor_Final/immediate_generator.v)	Read two source registers and decode I, S, B, U and J immediates.
[ALU](./RV32_Processor_Final/alu.v) and [branch comparator](./RV32_Processor_Final/branch_comparator.v)	Perform arithmetic, logic, shifts, address calculations and signed or unsigned comparisons.
[Data memory](./RV32_Processor_Final/data_memory.v) and [writeback logic](./RV32_Processor_Final/rv32_processor.v)	Handle byte, halfword and word transfers. Select memory data, the ALU result or PC + 4 for writeback.
Run the simulation
In ModelSim, set the working directory to [RV32_Processor_Final](./RV32_Processor_Final/) so that $readmemh can find program.hex. Enter these commands in the Transcript window. Skip the first command if the work library already exists.
vlib work
vlog *.v
vsim work.tb_cpu
run -all
The testbench prints a trace for 55 cycles, then checks all 32 registers, two data memory words and the final PC. A successful run prints the following message.
PASS: CPU, 32 registers, data memory and final PC match.
Trace the first three instructions. The test program loads 10 into x1 and 20 into x2, then adds them into x3. Look for 0000001E (30) in the ALU output when the PC is 00000008.
Tools & Technologies
- Verilog HDL — Digital circuit design and hardware modeling
- ModelSim — Simulation and waveform analysis
- RISC-V Assembly — Low-level processor programming
- Venus Simulator — RISC-V instruction execution
- Logisim — Digital logic circuit simulation
Repository Structure
Path	Contents
[Lab_01](./Lab_01/) through [Lab_09](./Lab_09/)	Individual laboratory exercises, listed in the lab index
[RV32_Processor_Final](./RV32_Processor_Final/)	Nine processor design files, a Verilog testbench and the hexadecimal test program
[EXTRACTION_NOTES.md](./EXTRACTION_NOTES.md)	Notes on the lab files
[README.md](./README.md)	Lab index, processor overview and simulation instructions
Author
Hunain Khawaja
BS Computer Engineering
FAST — National University of Computer and Emerging Sciences, Islamabad
