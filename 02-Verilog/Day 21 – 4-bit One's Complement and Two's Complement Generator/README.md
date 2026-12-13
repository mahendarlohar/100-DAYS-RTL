## Aim
To design a 4-bit one's complement and two's complement generator using Verilog HDL.

## Inputs
- A: 4-bit binary input.

## Outputs
- ones_comp: 4-bit one's complement output.
- twos_comp: 4-bit two's complement output.

## Design Description

**One's Complement:**
Invert every bit of the binary input.

**Two's Complement:**
Add 1 to the one's complement.

Formula:

One's Complement = ~A

Two's Complement = ~A + 1

## Verilog Concepts Used
- Bitwise NOT operator (~)
- Addition operator (+)
- Continuous assignment (assign)
- Combinational logic

## Testbench
- Tested all 16 input combinations.
- Used a for loop to generate inputs.
- Used $monitor to display simulation results.
- Verified both complement outputs.

## Simulation Tool
Vivado

## Result
The 4-bit one's complement and two's complement generator was successfully designed and simulated using Verilog HDL.
