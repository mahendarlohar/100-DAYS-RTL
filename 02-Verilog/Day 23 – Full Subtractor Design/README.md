## Objective
Designed a 1-bit Full Subtractor using Verilog HDL.

## Description
A Full Subtractor is a combinational circuit that subtracts two binary bits along with a borrow input.

### Inputs
- A 
- B 
- Bin 

### Outputs
- Difference
- Bout – Borrow output

## Boolean Expressions
- Difference = A ^ B ^ Bin
- Bout = (~A & B) | (~A & Bin) | (B & Bin)

## Truth Table

| A | B | Bin | Difference | Bout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

## Verification
All 8 input combinations were tested using a Verilog testbench.


