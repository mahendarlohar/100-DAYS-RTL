## Aim
To design a 4-bit Barrel Shifter using Verilog HDL.

## Inputs
- A: 4-bit input data
- shift: 2-bit shift amount
- dir: Shift direction

## Output
- Y: 4-bit shifted output

## Operations
- dir = 0: Left shift
- dir = 1: Right shift
- shift = 00: No shift
- shift = 01: Shift by 1 bit
- shift = 10: Shift by 2 bits
- shift = 11: Shift by 3 bits

## Design Type
Combinational Logic

## Verification
- Used a normal Verilog testbench.
- Tested both left and right shifts.
- Tested all shift combinations.
- Used $monitor to display outputs.
- Verified simulation in Xilinx Vivado.

## Tools Used
- Verilog HDL
- Xilinx Vivado

## Result
Successfully designed and simulated a
4-bit Barrel Shifter.
