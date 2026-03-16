# FFT Butterfly: High‑Level Synthesis of an 8‑point FFT Butterfly on FPGA

This repository contains the complete design and implementation of an **FFT butterfly system** developed through high‑level synthesis. Starting from a high‑level pseudocode, an RTL‑level description in **SystemVerilog** was created, hand‑scheduled under strict resource constraints (1 ALU + 1 multiplier), and successfully synthesised on an **Altera Cyclone V FPGA**. The design demonstrates how algorithmic specifications can be efficiently transformed into a control/data path sequential system with minimal hardware.

---

## 🚀 Project Overview

The Fast Fourier Transform (FFT) is a fundamental operation in digital signal processing. This project implements the core **butterfly computation** for an 8‑point FFT, described by the following equations:

Re(y) = Re(a) + [ (Re(b)Re(w)) - (Im(b)Im(w)) ]
Im(y) = Im(a) + [ (Re(b)Im(w)) + (Im(b)Re(w)) ]
Re(z) = Re(a) - [ (Re(b)Re(w)) - (Im(b)Im(w)) ]
Im(z) = Im(a) - [ (Re(b)Im(w)) + (Im(b)Re(w)) ]


Where:
- `a`, `b` are input complex numbers (8‑bit each, real and imaginary parts)
- `w` is the twiddle factor (pre‑stored for an 8‑point FFT)
- `y`, `z` are the butterfly outputs (8‑bit each, real and imaginary)

The goal was to realise this computation using only **one ALU** and **one multiplier**, requiring careful **scheduling and binding** of operations to meet resource constraints while minimising latency.

---

## ✨ Key Features

- **Resource‑Constrained Design** – Scheduled all arithmetic operations (8 multiplications, 8 additions/subtractions) using a single multiplier and a single ALU.
- **Hand‑Optimised Scheduling** – Derived a 9‑clock‑cycle schedule (16 controller states) from a data flow graph, reusing intermediate results (e.g., `m1`…`m4`, `temp1`, `temp2`).
- **Modular RTL Implementation** – Separated datapath and control path into distinct SystemVerilog modules: ALU, multiplier, register file, multiplexers, controller, and top‑level butterfly.
- **Efficient Hardware Sharing** – Employed 2:1 and 4:1 multiplexers to route operands to the shared ALU and multiplier; stored twiddle factors and intermediate values in registers.
- **Complete FPGA Flow** – Simulated with ModelSim, synthesised with Quartus Prime, and successfully deployed on an Altera Cyclone V board with proper I/O pin assignments and a clock divider for manual input.
- **Verified Correctness** – Tested with multiple input vectors; results matched manual calculations and Python/C reference models.

---

## 🧠 Architecture

The system consists of a **controller** (finite state machine) and a **datapath** containing the shared resources.

![Block Diagram](images/block_diagram_fft.png)  
*Figure: High‑level block diagram of the FFT butterfly datapath and controller.*

### Datapath Components

- **Multiplier** – 8×8 → 16‑bit, truncated to bits [14:7] as per specification.
- **ALU** – Performs addition/subtraction of two 8‑bit operands; subtraction implemented via two’s complement without an extra adder.
- **Register File** – Stores input values (`rea`, `ima`, `reb`, `imb`, twiddle factor), intermediate products (`m1`…`m4`), temporary sums (`temp1`, `temp2`), and final results (`rey`, `imy`, `rez`, `imz`).
- **Multiplexers**  
  - Two 2:1 MUXes feed the multiplier (selecting among `reb`, `imb`, `rew`, `imw`).  
  - Two 4:1 MUXes feed the ALU (selecting among `m1`…`m4`, `temp1`, `temp2`, `rea`, `ima`).
- **Controller** – A finite state machine with 16 states that generates all control signals (MUX selects, register write enables, ALU operation code) based on the scheduled operations.

### Scheduled Operation Flow

The hand‑optimised schedule (illustrated in the report) ensures that all multiplications and additions/subtractions are completed in 9 clock cycles, with results available for display in successive cycles.

---

## ⚙️ Implementation Results

- **Resource Utilisation** (Altera Cyclone V):
  - **1** Multiplier (DSP block)
  - **1** ALU (implemented in logic)
  - **~XX** ALMs (exact number can be added after synthesis)
  - **0** memory bits (all storage in registers)
- **Latency**: 9 clock cycles / 16 states
- **Data Width**: 8 bits (inputs, outputs, twiddle factors)
- **Clock Frequency**: Operates at board’s base frequency (divided for manual I/O)

> 💡 The design demonstrates that even with severe resource constraints, a complex algorithm like the FFT butterfly can be realised through careful scheduling and hardware sharing.

---

## 🛠️ Design Flow

1. **High‑Level Specification** – Start from pseudocode and derive data flow graph.
2. **Scheduling & Binding** – Manually schedule operations to meet resource constraints (1 ALU, 1 multiplier); bind operations to hardware.
3. **RTL Coding** – Write SystemVerilog modules for datapath and controller.
4. **Simulation** – Verify functionality with testbenches in ModelSim using multiple input vectors.
5. **Synthesis** – Synthesize the design in Quartus Prime; verify RTL netlist matches the planned datapath.
6. **FPGA Implementation** – Assign FPGA pins (switches, LEDs, clock, reset), implement a clock divider for manual operation, and program the device.
7. **On‑Board Testing** – Provide inputs via switches, observe outputs on LEDs, and validate against expected results.

---

## 🚦 Getting Started

### Prerequisites
- **Quartus Prime** (for synthesis and programming)
- **ModelSim/Questa** (for simulation, optional)
- **Altera Cyclone V FPGA board** (e.g., DE1-SoC, DE0‑Nano‑Soc, or custom board with switches and LEDs)

### Simulation
1. Clone this repository.
2. Open your simulator and compile all `.sv` files in the `rtl/` directory.
3. Run the provided testbench (`tb_fft_butterfly.sv`) to verify correct operation.
4. Check the waveform against the expected outputs listed in the report.

### Synthesis & Programming
1. Open the Quartus project file (`fft_butterfly.qpf`).
2. Ensure the target device is set to your specific Cyclone V FPGA.
3. Compile the design (Analysis & Synthesis → Fitter → Assembler).
4. Program the FPGA using the generated `.sof` file.
5. Use switches to provide the inputs (`rea`, `ima`, `reb`, `imb`, twiddle factor) and the `ReadyIn` button.
6. Observe the outputs on LEDs (or an attached 7‑segment display).

---

---

## 📈 Future Improvements

- Extend to a full 8‑point FFT by cascading multiple butterfly stages.
- Pipeline the design to increase throughput (at the cost of area).
- Implement a more advanced controller (e.g., microprogrammed) for flexibility.
- Add a UART interface to read inputs and outputs from a PC.

---

## 📚 References

- [ELEC6233 – High‑Level Synthesis course materials](https://secure.ecs.soton.ac.uk/notes/elec6233/)
- Altera Cyclone V Device Datasheet and User Manual
- Zwolinski, M., *Digital System Design with SystemVerilog*, Pearson, 2010.

---

## 👤 Author

**Akash Biyani**  
*MSc. Embedded Computing Systems*  
---

