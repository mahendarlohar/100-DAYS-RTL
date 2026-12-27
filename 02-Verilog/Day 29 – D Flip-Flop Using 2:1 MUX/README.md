## Aim
To design and verify a positive-edge-triggered D Flip-Flop using Verilog behavioral modeling and the 2:1 MUX feedback concept.

## Inputs
- D – Data input
- CLK – Clock input
- RST – Asynchronous reset

## Output
- Q – Flip-flop output

## Working Principle
- When reset is active, Q becomes 0.
- At the positive edge of the clock, Q captures D.
- Between clock edges, Q holds its previous value.

## Verification
The design is verified using a Verilog testbench and $monitor.

## Tools
- Verilog HDL
- Vivado

## Learning Outcome
Understood the relationship between a 2:1 MUX feedback path and sequential circuit behavior.
