## Objective
To design and verify a synchronous D Flip-Flop using Verilog HDL.

## Design Specifications
- Flip-Flop: D Flip-Flop
- Clock: Positive edge triggered
- Reset: Synchronous active-high reset
- Output: Q

## Working Principle
1. The D flip-flop captures input D at the positive edge of the clock.
2. When reset is HIGH at the positive clock edge, output Q becomes 0.
3. When reset is LOW, output Q follows the input D at the positive clock edge.
4. Output remains unchanged between clock edges.

## Verilog Design
Implemented a synchronous D flip-flop using an always block and non-blocking assignment.

## Testbench
- Generated clock using an always block.
- Applied synchronous reset.
- Tested different input values.
- Verified output Q using $monitor.

## Concepts Learned
- D Flip-Flop
- Synchronous reset
- Positive edge triggering
- Sequential logic
- Non-blocking assignments
- Clock-based data storage

## Expected Result
The output Q updates only at the positive edge of the clock according to D, unless reset is HIGH.

## Result
Successfully designed and simulated a synchronous D Flip-Flop using Verilog HDL.

## Tool
Xilinx Vivado
