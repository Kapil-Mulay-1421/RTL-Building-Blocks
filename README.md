# RTL Building Blocks

A curated collection of reusable Verilog RTL modules for digital design practice, reference, and simulation. This repository is intended as a learning resource for combinational logic, sequential logic, finite state machines, memory blocks, and simple datapath designs.

## Features

- Reusable Verilog modules for common digital design building blocks
- Coverage of combinational, sequential, memory, and pipeline-style designs
- Includes testbenches and simulation waveform files for selected examples
- Organized by functional category for easy navigation and reference

## Architecture

The repository is structured around core digital design areas:

- Combinational logic: ALU, multiplexers, and priority encoder
- Finite State Machines: traffic light controller and sequence detectors
- Arithmetic structures: ripple-carry adder
- Memory elements: RAM, ROM, and register bank
- Pipelining: simple pipeline-based datapath example
- Sequential logic: flip-flops, counters, and ring counter

Each module is designed to be self-contained and can be simulated independently with standard Verilog tooling.

## Directory Structure

```text
verilog/
├── combinational/
│   ├── alu/
│   ├── mux/
│   └── priority_encoder/
├── FSM/
│   ├── sequence_detectors/
│   └── traffic_light/
├── generate/
│   └── RCA/
├── memory/
│   ├── RAM/
│   ├── reg_bank/
│   └── ROM/
├── pipeline/
├── sequential/
│   ├── counter/
│   └── flip_flops/
```

## How to Run

Prerequisites:
- Icarus Verilog (iverilog)
- VVP for simulation
- GTKWave (optional) for waveform viewing

Example workflow:

```bash
iverilog -o alu_test combinational/alu/alu_tb.v combinational/alu/alu.v
vvp alu_test
```

To view waveforms:

```bash
gtkwave combinational/alu/alu.vcd
```

Run the commands from the repository root to simulate different modules and their corresponding testbenches.

## Results

This repository produces simulation outputs such as .vcd waveform files for selected examples. These files can be opened in GTKWave to inspect signal behavior and confirm design correctness.

Waveform and result images can be added below:

- Waveform image 1: Add screenshot here
- Waveform image 2: Add screenshot here
- Simulation output summary: Add notes here

## Future Improvements

- Add more RTL modules for advanced DSP, control, and communication blocks
- Include a unified test harness for easier batch simulation
