# Dual-Clock Asynchronous FIFO Design

## Overview

This project implements a parameterized **Asynchronous FIFO (First-In, First-Out)** using Verilog HDL. It enables reliable data transfer between two independent clock domains using Gray-code pointers and clock-domain synchronization techniques.

The design uses independent read and write clocks, binary and Gray-code pointer conversion, and two-stage synchronizers to support safe clock-domain crossing (CDC).

The design is synthesized using **Yosys** with the **Sky130 standard-cell library**. Functional simulation is performed using Icarus Verilog, and simulation waveforms are analyzed using GTKWave.

## Features

- Independent read and write clock domains.
- Parameterized data width and FIFO address width.
- Binary and Gray-code pointer implementation.
- Two-stage synchronizers for clock-domain crossing.
- FIFO full and empty detection.
- Dual-clock FIFO memory.
- RTL synthesis and Sky130 technology mapping.
- Simulation waveform analysis.
- Synthesized logic diagram generation.

## Design Specifications

| Parameter | Default Value |
|---|---|
| Data Width | 8 bits |
| Address Width | 3 bits |
| FIFO Depth | 8 entries |
| Write Clock | Independent |
| Read Clock | Independent |
| Pointer Encoding | Binary and Gray Code |
| Synchronization | Two-stage synchronizers |

## Architecture

The asynchronous FIFO consists of the following main components:

1. **FIFO Memory:** Stores data temporarily during transfer between clock domains.
2. **Write Pointer Logic:** Controls data writing and generates the write-side Gray-code pointer.
3. **Read Pointer Logic:** Controls data reading and generates the read-side Gray-code pointer.
4. **Clock Domain Synchronizers:** Synchronize Gray-code pointers between the independent clock domains.
5. **Full and Empty Detection:** Determines whether the FIFO can accept new data or provide data for reading.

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
├── README.md
│
└── images/
    ├── waveform.png
    └── async_fifo.svg
```

## Project Files Description

| File | Description |
|---|---|
| `async_fifo.v` | Main asynchronous FIFO RTL module |
| `block_a.v` | Supporting design module |
| `block_b.v` | Supporting design module |
| `top.v` | Top-level module |
| `top_tb.v` | Verilog testbench |
| `synth.ys` | Yosys synthesis script |
| `run.sh` | Simulation execution script |
| `synth_view.sh` | Synthesis and schematic generation script |
| `async_fifo_netlist.v` | Synthesized Verilog netlist |
| `async_fifo.dot` | Graphviz design representation |
| `async_fifo.svg` | Generated logic diagram |
| `synth.log` | Synthesis log |
| `top_tb.vcd` | Simulation waveform data |
| `images/` | Project diagrams and screenshots |

## Tools and Technologies Used

- **Verilog HDL** – RTL design and implementation.
- **Icarus Verilog** – Functional simulation.
- **GTKWave** – Waveform visualization and analysis.
- **Yosys** – RTL synthesis.
- **Sky130** – Standard-cell library.
- **Graphviz** – Schematic visualization.
- **Linux** – Development environment.

## Simulation

### Install Required Tools

```bash
sudo apt update
sudo apt install iverilog gtkwave
```

### Run Simulation

Give execution permission to the simulation script:

```bash
chmod +x run.sh
```

Execute the script:

```bash
./run.sh
```

The simulation flow:

1. Compiles the Verilog design files.
2. Executes the testbench.
3. Generates the `top_tb.vcd` waveform file.
4. Opens GTKWave to visualize the simulation signals.

## Synthesis

The asynchronous FIFO design is synthesized using Yosys with the Sky130 standard-cell library.

### Required Tools

- Yosys
- Sky130 Liberty file
- Graphviz

### Run Synthesis

Give execution permission:

```bash
chmod +x synth_view.sh
```

Run the synthesis script:

```bash
./synth_view.sh
```

### Synthesis Flow

The synthesis process includes:

1. RTL file reading and hierarchy checking.
2. Process conversion and optimization.
3. FSM and memory optimization.
4. Technology mapping.
5. Sequential-cell mapping using `dfflibmap`.
6. Combinational mapping using ABC.
7. Design checking and statistics.
8. Netlist and DOT schematic generation.

**Note:** Update the Sky130 Liberty file path in `synth.ys` according to your local system configuration.

## Generated Outputs

| File | Description |
|---|---|
| `top_tb.vcd` | Simulation waveform data |
| `synth.log` | Yosys synthesis log |
| `async_fifo_netlist.v` | Synthesized Verilog netlist |
| `async_fifo.dot` | Graphviz design representation |
| `async_fifo.svg` | Synthesized design visualization |

## Project Images

### 1. Asynchronous FIFO RTL / Logic Diagram

This diagram represents the synthesized logic structure of the dual-clock asynchronous FIFO.

![Asynchronous FIFO RTL / Logic Diagram](images/async_fifo.svg)

### 2. Simulation Waveform

The simulation waveform illustrates the behavior of the FIFO during read and write operations across independent clock domains.

![Asynchronous FIFO Simulation Waveform](images/waveform.png)

## Verification

The asynchronous FIFO is tested using a Verilog testbench (`top_tb.v`) to evaluate its behavior across independent read and write clock domains.

The verification process includes:

- Applying independent read and write clock signals.
- Writing data into the FIFO.
- Reading stored data from the FIFO.
- Checking FIFO full and empty status.
- Observing data transfer between clock domains.
- Analyzing signal transitions using GTKWave.

The testbench is used to verify the FIFO functionality under different operating conditions.

## Applications

Asynchronous FIFOs are commonly used in:

- Clock Domain Crossing (CDC) applications.
- Digital communication systems.
- Processor and peripheral interfaces.
- FPGA-based digital systems.
- Data buffering between independent clock domains.

## Learning Outcomes

Through this project, I gained practical experience in:

- Asynchronous FIFO architecture and design.
- RTL coding using Verilog HDL.
- Binary and Gray-code pointer implementation.
- Clock Domain Crossing techniques.
- FIFO full and empty detection.
- Functional simulation and debugging.
- Waveform analysis using GTKWave.
- Logic synthesis using Yosys.
- Sky130 standard-cell technology mapping.

## Future Improvements

- Perform FPGA implementation and hardware validation.
- Improve CDC verification using additional test scenarios.
- Analyze power, performance, and area (PPA).
- Optimize FIFO architecture for hardware efficiency.
- Add automated functional verification.

## Acknowledgements

I would like to thank the open-source EDA community and the developers of Yosys, Icarus Verilog, GTKWave, and the Sky130 PDK for providing tools and resources that support digital design, simulation, and synthesis.

## Author

**Shaik Abdul Matheen**

B.Tech – Electronics and Communication Engineering  
RGUKT RK Valley

GitHub: [MatheenShaik269](https://github.com/MatheenShaik269)
