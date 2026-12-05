To design a BCD to 7-segment display decoder using Verilog HDL.

## Inputs
- `bcd[3:0]` – 4-bit BCD input.

## Outputs
- `seg[6:0]` – Seven-segment display output.

## Working Principle
The decoder converts a 4-bit BCD input into a 7-bit output to display decimal digits from 0 to 9.

## Design
Implemented using:
- `always @(*)`
- `case` statement
- `default` condition

## Verification
Tested all 16 possible input combinations using a Verilog testbench.

## Tools
- Verilog HDL
- Xilinx Vivado
