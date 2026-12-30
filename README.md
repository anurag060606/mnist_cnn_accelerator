# MNIST CNN Accelerator on FPGA

An FPGA based hardware accelerator for handwritten digit classification using a custom RTL implementation of a Convolutional Neural Network (CNN) on the **PYNQ-Z2 (Zynq-7000 SoC)** platform.

The project explores hardware acceleration of neural network inference by implementing a quantized CNN in Verilog and integrating it with the ARM processing system through AXI-based communication infrastructure.

## Overview

The project implements a two-layer CNN for classifying handwritten digits from the MNIST dataset (0–9).

The neural network is initially developed and evaluated in software using floating-point arithmetic. Its inference operations are subsequently implemented in synthesizable Verilog using 8-bit fixed-point arithmetic, allowing the computational workload to be executed on the FPGA fabric.

The ARM Cortex-A9 processing system handles software-side operations and controls data transfers, while the programmable logic executes the CNN inference.

### Hardware Data Path

The system uses AXI DMA for transferring image data between DDR memory and the CNN accelerator.

The input and output transfers use AXI4-Stream interfaces, while memory accesses are performed through AXI memory-mapped interfaces.

The general data flow is:

```text
                 ARM Cortex-A9
                       |
                       |
                 DDR Memory
                       |
                       |
                    AXI DMA
                       |
                  MM2S Channel
                       |
                  AXI4-Stream
                       |
                  Input FIFO
                       |
                       v
                +-------------+
                |             |
                | CNN         |
                | Accelerator |
                |             |
                +-------------+
                       |
                  AXI4-Stream
                       |
                 Output FIFO
                       |
                  S2MM Channel
                       |
                    AXI DMA
                       |
                       v
                  DDR Memory
                       |
                       |
                 ARM Cortex-A9
```

The processor configures the DMA through its AXI4-Lite control interface. AXI SmartConnect and AXI Interconnect IPs provide the required connectivity between the processing system, DMA and memory interfaces.

## CNN Hardware Implementation

The neural network consists of two computational layers and is implemented as a custom RTL accelerator.

The hardware implementation uses 8-bit fixed-point arithmetic instead of the 32-bit floating-point representation used in the software model.

This reduces hardware resource requirements and allows the network to execute using FPGA logic.

**Implementation characteristics:**

- Two-layer CNN architecture.
- MNIST handwritten digit classification.
- Synthesizable Verilog RTL.
- 8-bit fixed-point computation.
- AXI4-Stream input and output interfaces.

## Performance Results

| Metric | Software | FPGA |
|---|---:|---:|
| Arithmetic precision | FP32 | 8-bit fixed-point |
| Classification accuracy | 96% | 90% |
| Operating frequency | ARM Cortex-A9 at 650 MHz | 60 MHz |

**Performance observations:**

- Achieved approximately 35× speedup over the ARM Cortex-A9 implementation.
- Achieved approximately 2.7× speedup over the optimized PyTorch baseline.
- Hardware timing closure achieved at 60 MHz with 2.18 ns slack.

The reduction in classification accuracy is associated with the transition from floating-point to 8-bit fixed-point arithmetic.

## Tools and Technologies

- **HDL:** Verilog
- **Platform:** PYNQ-Z2
- **Processor:** ARM Cortex-A9
- **Communication:** AXI4, AXI4-Lite, AXI4-Stream
- **DMA:** AXI DMA
- **Software:** Python, NumPy, Flask
- **Machine Learning:** CNN, MNIST
