## Aim
To design a 4-bit even parity generator using Verilog HDL.

## Description
An even parity generator generates an additional parity bit
to make the total number of 1s in the data even.

## Inputs
- data [3:0]

## Output
- parity

## Logic
parity = data[3] ^ data[2] ^ data[1] ^ data[0];

## Design Type
Combinational Logic

## Verification
Testbench checks all 16 possible input combinations.

## Tool
Vivado

## Result
The even parity generator was successfully designed
and verified using simulation.
