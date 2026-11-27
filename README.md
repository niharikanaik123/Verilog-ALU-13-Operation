# 8-Bit 13-Operation ALU Design Using Verilog

## Project Overview

This project implements an **8-bit Arithmetic Logic Unit (ALU)** using Verilog-2001. The ALU performs 13 arithmetic, logical and shift operations based on a 4-bit opcode.

The design follows a **structural RTL modeling approach**, where individual operation modules are instantiated inside a top-level ALU module. A case statement selects the required operation and routes its result and status flags to the outputs.

The design is simulated and functionally verified using **Xilinx Vivado (XSim)**.

## Features

- 8-bit input operands (A and B)
- 4-bit opcode-based operation selection
- 13 arithmetic, logical and shift operations
- Structural module instantiation
- Opcode decoding using case statements
- Combinational RTL design
- Carry, Zero, Sign and Overflow flag generation
- Self-checking Verilog testbench
- Functional simulation using Vivado XSim

## ALU Operations

| Opcode | Operation | Description |
|:---:|---|---|
| 0000 | ADD | A + B |
| 0001 | SUB | A - B |
| 0010 | AND | A AND B |
| 0011 | OR | A OR B |
| 0100 | XOR | A XOR B |
| 0101 | NOT A | Bitwise complement of A |
| 0110 | NAND | ~(A AND B) |
| 0111 | NOR | ~(A OR B) |
| 1000 | SLL | Logical left shift of A by B[2:0] |
| 1001 | SRL | Logical right shift of A by B[2:0] |
| 1010 | INC | Increment A by 1 |
| 1011 | DEC | Decrement A by 1 |
| 1100 | PASS B | Transfer B to the output |

Opcodes 1101, 1110 and 1111 are reserved and produce the default output.

## Input and Output Signals

| Signal | Direction | Width | Description |
|---|---|---|---|
| A | Input | 8 bits | First operand |
| B | Input | 8 bits | Second operand |
| Opcode | Input | 4 bits | Operation selector |
| Result | Output | 8 bits | ALU operation result |
| Carry | Output | 1 bit | Carry-out for ADD and borrow indicator for SUB |
| Zero | Output | 1 bit | High when Result is zero |
| Sign | Output | 1 bit | Most significant bit of Result |
| Overflow | Output | 1 bit | Signed overflow indicator for ADD and SUB |

## Status Flag Description

- **Carry Flag:** For ADD, indicates carry-out. For SUB, indicates borrow (1 when borrow occurs).
- **Zero Flag:** Set to 1 when the ALU result is zero.
- **Sign Flag:** Represents the most significant bit of the result (Result[7]).
- **Overflow Flag:** Indicates signed arithmetic overflow during addition or subtraction.

Carry and Overflow are set to zero for operations other than ADD and SUB.

## Design Architecture

The ALU consists of 13 individual functional modules instantiated inside the top-level module.

The top-level ALU receives operands A and B along with a 4-bit opcode.

Each functional module performs its respective operation. The opcode selection logic routes the selected module's result and flags to the final ALU outputs.

```text
                    A, B, Opcode
                         |
                         v
                  +--------------+
                  |   Alu_top    |
                  +--------------+
                         |
              +----------+----------+
              |          |          |
              v          v          v
           alu_add    alu_sub    alu_and
              |          |          |
              +----------+----------+
                         |
                  Other ALU Modules
                         |
                         v
                 Opcode Case Selector
                         |
                         v
                +-------------------+
                | Result and Flags  |
                +-------------------+
```

## Project Directory Structure
```text

13-Operation-Verilog-ALU/
│
├── RTL/
│   ├── alu_add.v
│   ├── alu_sub.v
│   ├── alu_and.v
│   ├── alu_or.v
│   ├── alu_xor.v
│   ├── alu_not.v
│   ├── alu_nand.v
│   ├── alu_nor.v
│   ├── alu_SLL.v
│   ├── alu_SRL.v
│   ├── alu_INC.v
│   ├── alu_DEC.v
│   ├── alu_pass.v
│   └── Alu_top.v
│
├── Testbench/
│   └── alu_tb.v
│
├── Simulation/
│   └── simulation_results/
│
└── README.md
```
## Tools and Technologies

- **HDL:** Verilog-2001
- **Design Tool:** Xilinx Vivado
- **Simulation Tool:** Vivado XSim
- **Design Methodology:** Structural and Behavioral RTL Modeling
- **Verification:** Self-checking Verilog testbench
- **Design Type:** Combinational Logic

## How to Run the Simulation in Vivado

1. Open Xilinx Vivado.
2. Create a new RTL project.
3. Add all Verilog design files under Design Sources.
4. Add `alu_tb.v` under Simulation Sources.
5. Set `alu_tb` as the simulation top module.
6. Run Behavioral Simulation.
7. Observe the Result, Carry, Zero, Sign and Overflow signals in the waveform window.
8. Check the simulation console for PASS/FAIL messages from the testbench.

## Verification Scenarios

The self-checking testbench is designed to verify:

- All 13 supported ALU operations.
- Arithmetic and logical operations.
- Addition carry and signed overflow.
- Subtraction borrow.
- Increment and decrement boundary conditions.
- Logical left and right shift operations.
- Zero and Sign flag generation.
- Invalid opcode handling.

## Learning Outcomes

Through this project, I gained practical experience in:

- Combinational RTL design using Verilog-2001.
- Structural modeling and module instantiation.
- Opcode decoding using case statements.
- Arithmetic and logical circuit implementation.
- Two's complement subtraction.
- Signed overflow and carry/borrow flag generation.
- Writing self-checking Verilog testbenches.
- Functional simulation and debugging using Xilinx Vivado.

## Author

**Niharika Naik**


*Developed as a practical RTL design and functional verification project using Verilog and Xilinx Vivado.*
