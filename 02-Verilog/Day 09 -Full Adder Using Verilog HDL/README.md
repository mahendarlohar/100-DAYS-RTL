## Objective
To design and simulate a 1-bit Full Adder using Verilog HDL.

## Description
A Full Adder is a combinational logic circuit that performs the addition of three 1-bit inputs: A, B, and Carry-in (Cin).

It generates two outputs:
- Sum
- Carry-out (Cout)

## Inputs
- A – First input bit
- B – Second input bit
- Cin – Carry input from the previous stage

## Outputs
- Sum – Addition result
- Cout – Carry output

## Boolean Expressions

Sum:
Sum = A ^ B ^ Cin

Carry:
Cout = (A & B) | (B & Cin) | (A & Cin)


## Design Implementation
- Implemented using Verilog HDL.
- Used XOR, AND, and OR logic operators.
- Used continuous assignments (assign) for combinational logic.

## Verification
- Created a separate Verilog testbench.
- Applied all 8 possible input combinations.
- Verified Sum and Carry outputs using simulation.
- Observed the output waveforms in Xilinx Vivado.

## Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Tools Used
- Verilog HDL
- Xilinx Vivado
- GitHub

## Learning Outcomes
- Understood Full Adder functionality.
- Learned Sum and Carry Boolean expressions.
- Practiced combinational circuit design.
- Improved Verilog coding and testbench development skills.
