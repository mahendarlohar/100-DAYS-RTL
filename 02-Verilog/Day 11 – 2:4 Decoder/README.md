# Day 11 – 2:4 Decoder Using Verilog HDL

## Objective
Designed a 2:4 Decoder using Verilog HDL.

## Inputs
- A – Input bit 1
- B – Input bit 0

## Outputs
- Y[3:0] – Four decoded outputs

## Truth Table

| A | B | Y[3:0] |
| 0 | 0 | 0001 |
| 0 | 1 | 0010 |
| 1 | 0 | 0100 |
| 1 | 1 | 1000 |

## Working Principle
A 2:4 decoder converts 2-bit binary input into one of four active-HIGH outputs.

Only one output is HIGH for each valid input combination.

## Verilog Concepts Used
- Combinational logic
- `always @(*)`
- `case` statement
- Module instantiation
- Testbench development

## Verification
- Developed a Verilog testbench.
- Tested all four input combinations.
- Verified the output using Vivado simulation.
- Observed the output waveform.

## Tools Used
- Verilog HDL
- Xilinx Vivado

## Learning Outcomes
- Understood decoder operation.
- Learned combinational logic design using a case statement.
- Practised Verilog simulation and waveform analysis.
