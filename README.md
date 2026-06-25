# 4×4 Wallace Tree Multiplier (Verilog)

## Overview

This project implements a **4×4 Wallace Tree Multiplier** in Verilog using **structural modeling**. The design generates partial products using AND gates and reduces them through multiple stages of Half Adders and Full Adders following the Wallace Tree reduction algorithm to produce an 8-bit product.

The objective of this project is to demonstrate the implementation of a high-speed combinational multiplier while reinforcing hierarchical RTL design, module reuse, and digital arithmetic concepts.


## Features

- Structural RTL implementation in Verilog
- 4-bit × 4-bit unsigned multiplication
- Wallace Tree reduction architecture
- Modular design using reusable Half Adder and Full Adder modules
- Three-stage reduction network
- Dedicated testbench for functional verification

## Structure

Wallace tree multiplier as the top level module, full adder and half adder are instantiated as the submodules. 
 

## Simulation

The design was simulated using **Xilinx Vivado Simulator**.
Dedicated Testbench for Full adder and Wallace tree multiplier.
Simulation outputs confirm that the generated product matches the expected multiplication result.


## Example

| A | B | Product |
|---|---|---------|
| 0011 | 0100 | 00001100 |
| 0101 | 0000 | 00000000 |


## Tools Used

- Verilog HDL
- Xilinx Vivado
- Git
- GitHub


## Learning Outcomes

This project strengthened understanding of:

- Structural RTL design
- Hierarchical module instantiation
- Wallace Tree multiplication algorithm
- Combinational arithmetic circuits
- Functional verification using Verilog testbenches
- Version control using Git and GitHub


## Future Improvements

Planned enhancements include:

- Parameterizable N-bit Wallace Tree Multiplier
- Self-checking testbench
- Randomized test vectors
- SystemVerilog-based verification
- UVM verification environment


## Author

Delvin John
Master of Engineering – Electrical and Computer Engineering  
University of Ottawa

Interested in:
- Digital Design
- ASIC Design
- Design Verification
- VLSI


