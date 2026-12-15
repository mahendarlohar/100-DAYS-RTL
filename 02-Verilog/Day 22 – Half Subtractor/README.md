## Objective
Designed a 1-bit Half Subtractor using Verilog HDL.

## Description
A Half Subtractor is a combinational circuit that subtracts one binary bit from another.

It has:
- Two inputs: A and B
- Two outputs: Difference and Borrow

## Boolean Expressions
- Difference = A ^ B
- Borrow = (~A) & B

## Truth Table

| A | B | Difference | Borrow |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |

## Verification
All four input combinations were tested using a Verilog testbench.
