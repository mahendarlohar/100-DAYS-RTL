## Objective
Designed a 4-bit Binary to Gray Code Converter using Verilog HDL.

## Design Details
- Input: 4-bit Binary
- Output: 4-bit Gray Code
- Design Type: Combinational Logic

## Conversion Logic
- Gray[3] = Binary[3]
- Gray[2] = Binary[3] ^ Binary[2]
- Gray[1] = Binary[2] ^ Binary[1]
- Gray[0] = Binary[1] ^ Binary[0]

## Verification
- Verilog testbench
- Used `$monitor` to display input and output.
- Tested all 16 possible input combinations.

## Tools Used
- Verilog HDL
- Xilinx Vivado

## Result
Successfully designed and simulated a 4-bit Binary to Gray Code Converter.

## Application
Gray code is commonly used in asynchronous FIFO pointer synchronization to reduce multi-bit transition problems during clock domain crossing.
