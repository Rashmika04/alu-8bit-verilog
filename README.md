# 8-bit ALU in Verilog

An 8-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL.  
This project includes a complete testbench and was simulated using **Icarus Verilog** on a MacBook M2 Air.

## Features

- Supports 8 operations:
  - ADD
  - SUB
  - AND
  - OR
  - XOR
  - NOT
  - Logical Shift Left (SLL)
  - Logical Shift Right (SRL)
- Outputs:
  - 8-bit Result
  - Zero flag
  - Carry flag

## Project Structure

- `alu.v` → RTL design of the 8-bit ALU
- `alu_tb.v` → Testbench with multiple test cases
- `Makefile` → Easy simulation and synthesis commands

## How to Simulate

### Requirements
- Icarus Verilog
- GTKWave (for viewing waveforms)

### Commands

```bash
# Compile and simulate
make sim

# View waveform
make wave

# Synthesize with Yosys
make synth

Tools Used

HDL: Verilog
Simulator: Icarus Verilog
Waveform Viewer: GTKWave
Synthesis: Yosys
Editor: VS Code
Platform: MacBook M2 Air (Apple Silicon)

Author
Rashmika Peddini
B.Tech - Electronics and Communication Engineering
Aspiring for MS in Electrical and Computer Engineering (VLSI)

License
This project is open source and available under the MIT License.

