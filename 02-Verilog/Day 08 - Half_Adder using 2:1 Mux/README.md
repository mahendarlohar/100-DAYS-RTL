## Objective
To design and implement a Half Adder using two 2:1 Multiplexers in Verilog HDL.

## Inputs
- A – First input
- B – Second input

## Outputs
- Sum – Addition result
- Carry – Carry output

## Boolean Expressions
- Sum = A XOR B
- Carry = A AND B

## Design Approach
- Designed a 2:1 Multiplexer module.
- Implemented XOR logic using a MUX.
- Implemented AND logic using a MUX.
- Combined both MUX outputs to implement a Half Adder.

## Design Files
- half_adder_using_mux.v – Verilog design code.
- tb_half_adder_using_mux.v – Testbench for verification.

## Truth Table

| A | B | Sum | Carry |
|---|---|-----|-------|
| 0 | 0 |  0  |   0   |
| 0 | 1 |  1  |   0   |
| 1 | 0 |  1  |   0   |
| 1 | 1 |  0  |   1   |

## Simulation
- Tested all four input combinations.
- Verified Sum and Carry outputs.
- Simulation performed using Xilinx Vivado.

## Tools Used
- Verilog HDL
- Xilinx Vivado
- GitHub

## Learning Outcomes
- Understood Half Adder functionality.
- Learned to implement XOR and AND using MUX.
- Practiced structural Verilog coding.
- Improved module instantiation skills.
- Verified digital logic through simulation.


## Next Challenge
Implement a Full Adder using 2:1 Multiplexers.
