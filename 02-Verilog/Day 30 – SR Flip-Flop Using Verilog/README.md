## Aim
To design and verify a positive-edge-triggered SR Flip-Flop with asynchronous active-high reset using Verilog HDL.

## Inputs
- clk – Clock
- rst – Asynchronous reset
- s – Set input
- r – Reset input

## Outputs
- q – Main output
- q_bar – Complementary output

## Truth Table

| S | R | Q(next) | Operation |
|---|---|---|---|
| 0 | 0 | Q | Hold |
| 0 | 1 | 0 | Reset |
| 1 | 0 | 1 | Set |
| 1 | 1 | X | Invalid |

## Design Features
- Positive-edge-triggered operation.
- Asynchronous active-high reset.
- Complementary output.
- Non-blocking assignments.
- Case-based sequential logic.

## Verification
The design was verified using a Verilog testbench with:
- Clock generation.
- Reset operation.
- Hold operation.
- Set operation.
- Reset operation.
- Invalid input condition.
- `$monitor` for observing signal changes.


