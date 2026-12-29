## Objective
To design and verify a JK Flip-Flop using
behavioral modeling in Verilog HDL.

## Inputs
- clk: Clock input
- rst: Asynchronous active-high reset
- j: J input
- k: K input

## Outputs
- q: Normal output
- q_bar: Complementary output

## Truth Table

| J | K | Next State | Operation |
|---|---|------------|-----------|
| 0 | 0 | Q          | Hold      |
| 0 | 1 | 0          | Reset     |
| 1 | 0 | 1          | Set       |
| 1 | 1 | Q_bar      | Toggle    |

## Design Description
- The JK Flip-Flop is a sequential circuit.
- It operates on the positive edge of the clock.
- It has an asynchronous active-high reset.
- When J and K are both HIGH, the output toggles.

## Verification
The design is verified using a Verilog testbench.
The $monitor task displays input and output values.
.
