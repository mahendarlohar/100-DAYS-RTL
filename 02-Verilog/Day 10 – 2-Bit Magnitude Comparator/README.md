## Objective
Design and verify a 2-bit magnitude comparator using Verilog HDL.

## Description
A magnitude comparator is a combinational logic circuit that compares two binary numbers and determines their relationship.

It produces three outputs:

- **A_gt_B:** HIGH when A is greater than B.
- **A_lt_B:** HIGH when A is less than B.
- **A_eq_B:** HIGH when A is equal to B.

## Inputs
- A[1:0] – First 2-bit binary number
- B[1:0] – Second 2-bit binary number

## Outputs
- A_gt_B – A is greater than B
- A_lt_B – A is less than B
- A_eq_B – A is equal to B

## Truth Table

| A | B |A_gt_B|A_lt_B|A_eq_B|
| 00 | 00 | 0 | 0 | 1 |
| 00 | 01 | 0 | 1 | 0 |
| 01 | 00 | 1 | 0 | 0 |
| 01 | 01 | 0 | 0 | 1 |
| 10 | 00 | 1 | 0 | 0 |
| 10 | 01 | 1 | 0 | 0 |
| 10 | 10 | 0 | 0 | 1 |
| 10 | 11 | 0 | 1 | 0 |
| 11 | 00 | 1 | 0 | 0 |
| 11 | 01 | 1 | 0 | 0 |
| 11 | 10 | 1 | 0 | 0 |
| 11 | 11 | 0 | 0 | 1 |

## Design Approach
Implemented using behavioral Verilog HDL with relational operators:

- `>` Greater than
- `<` Less than
- `==` Equal to

## Verification
- Created a Verilog testbench.
- Tested all 16 possible input combinations.
- Observed the output using Vivado simulation.
- Verified greater-than, less-than and equal conditions.

## Key Learning
1. Understanding magnitude comparison.
2. Using relational operators in Verilog.
3. Combinational logic design.
4. Testbench development.
5. Exhaustive input verification.

## Tools Used
- Language: Verilog HDL
- Simulator: Xilinx Vivado

## Conclusion
Successfully designed and simulated a 2-bit magnitude comparator that compares two binary numbers and generates greater-than, less-than and equal outputs.
