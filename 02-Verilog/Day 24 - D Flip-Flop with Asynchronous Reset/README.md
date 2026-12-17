## Aim
To design and verify a positive-edge-triggered D Flip-Flop with an active-high asynchronous reset using Verilog HDL.

## Inputs
- clk: Clock signal
- rst: Active-high asynchronous reset
- D: Data input

## Outputs
- Q: Data output
- Qbar: Complement of output Q

## Working Principle
- When reset is HIGH, Q becomes 0 immediately.
- At the positive edge of the clock, Q captures the input D.
- Between clock edges, Q holds its previous value.
- Qbar is always the complement of Q.

## RTL Design
Implemented using:
- always block
- Positive-edge-triggered clock
- Asynchronous reset
- Non-blocking assignment

## Testbench
The testbench verifies:
1. Asynchronous reset operation.
2. D = 0 operation.
3. D = 1 operation.
4. Output holding between clock edges.
5. Complementary output Qbar.

## Expected Result
The D Flip-Flop captures the input data at every positive clock edge and resets immediately when reset is HIGH.

