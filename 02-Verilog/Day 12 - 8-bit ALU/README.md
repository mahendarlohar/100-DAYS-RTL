## Objective
Design and verify an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

## Operations

| SEL | Operation | Function |
| 00 | Addition | A + B |
| 01 | Subtraction | A - B |
| 10 | AND | A & B |
| 11 | OR | A \| B |

## Inputs
- A [7:0] – First input
- B [7:0] – Second input
- SEL [1:0] – Operation selection

## Output
- Y [7:0] – ALU result

## Design Approach
- Used `always @(*)` for combinational logic.
- Used `case` statement for operation selection.
- Used blocking assignments.

## Verification
- Created a Verilog testbench.
- Tested all four operations.
- Applied different input combinations.
- Verified outputs using Vivado simulation.

## Learning Outcomes
- ALU design
- Combinational logic
- Case statements
- Arithmetic and bitwise operations
- Testbench development

## Tools Used
- Language: Verilog HDL
- Simulator: Xilinx Vivado
