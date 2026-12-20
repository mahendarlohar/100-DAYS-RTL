## Objective
To design and verify a 4-bit synchronous up counter using Verilog HDL.

## Description
A synchronous counter is a sequential circuit in which all flip-flops operate using the same clock signal.

The counter increments its value by one at every positive clock edge.

## Design Specifications
- Counter Width: 4 bits
- Counter Type: Synchronous Up Counter
- Clock: Positive edge triggered
- Reset: Synchronous active-high
- Count Range: 0 to 15

## Working Principle
1. All flip-flops receive the same clock.
2. Reset sets the counter to 0000.
3. At every positive clock edge, the counter increments by one.
4. After reaching 1111, the counter wraps around to 0000.

## Testbench
- Clock generation
- Synchronous reset testing
- Counter increment verification
- Reset during operation

## Concepts Learned
- Synchronous counters
- Sequential logic
- D Flip-Flops
- Clock triggering
- Binary counting
- Counter overflow

## Result
Successfully designed and simulated a 4-bit synchronous up counter using Verilog HDL.
