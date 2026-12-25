# Dual-Clock Asynchronous FIFO Design

## Overview

This project implements a parameterized **Asynchronous FIFO (First-In, First-Out)** using Verilog HDL. It enables data transfer between two independent clock domains using Gray-code pointers and clock-domain synchronization.

The design is synthesized using **Yosys** with the **Sky130 standard-cell library**. Functional simulation is performed using Icarus Verilog, and waveforms can be viewed using GTKWave.

## Features

- Independent read and write clock domains.
- Parameterized data width and FIFO address width.
- Binary and Gray-code pointer implementation.
- Two-stage synchronizers for clock-domain crossing.
- FIFO full and empty detection.
- Dual-clock FIFO memory.
- RTL synthesis and Sky130 technology mapping.

## Design Specifications

| Parameter | Default Value |
|---|---|
| Data Width | 8 bits |
| Address Width | 3 bits |
| FIFO Depth | 8 entries |
| Write Clock | Independent |
| Read Clock | Independent |

## Project Structure

```text
Dual-Clock-Async-FIFO-Design/
│
├── async_fifo.v
├── block_a.v
├── block_b.v
├── top.v
├── top_tb.v
│
├── synth.ys
├── run.sh
├── synth_view.sh
│
├── async_fifo_netlist.v
├── async_fifo.dot
├── async_fifo.svg
├── synth.log
├── top_tb.vcd
│
└── images/
    ├── waveform.png
    └── async_fifo.svg
```

## Tools Used

- Verilog HDL
- Icarus Verilog – RTL simulation
- GTKWave – Waveform visualization
- Yosys – Logic synthesis
- Sky130 – Standard-cell library
- Graphviz – Schematic visualization

## Simulation

Install the required simulation tools:

```bash
sudo apt install iverilog gtkwave
```

Run the simulation:

```bash
chmod +x run.sh
./run.sh
```

The script compiles the Verilog modules, executes the testbench, generates `top_tb.vcd`, and opens GTKWave.

## Synthesis

The FIFO core is synthesized using the Yosys synthesis script.

Required tools:
- Yosys
- Sky130 Liberty file
- Graphviz

Run synthesis:

```bash
chmod +x synth_view.sh
./synth_view.sh
```

The synthesis flow includes:

1. RTL file reading and hierarchy checking.
2. Process conversion and optimization.
3. FSM and memory optimization.
4. Technology mapping.
5. Sequential-cell mapping using `dfflibmap`.
6. Combinational mapping using ABC.
7. Design checking and statistics.
8. Netlist and DOT schematic generation.

**Note:** Update the Sky130 Liberty file path in `synth.ys` to match your system.

## Generated Outputs

| File | Description |
|---|---|
| `top_tb.vcd` | Simulation waveform data |
| `synth.log` | Yosys synthesis log |
| `async_fifo_netlist.v` | Synthesized Verilog netlist |
| `async_fifo.dot` | Graphviz design representation |
| `async_fifo.svg` | Synthesized design visualization |

## Acknowledgements

I would like to thank the open-source EDA community and the developers of Yosys, Verilator, Icarus Verilog, GTKWave, and the Sky130 PDK for providing tools and resources that support digital design, simulation, and synthesis.

## Author

**Shaik Abdul Matheen**

B.Tech – Electronics and Communication Engineering

GitHub: [MatheenShaik269](https://github.com/MatheenShaik269)
