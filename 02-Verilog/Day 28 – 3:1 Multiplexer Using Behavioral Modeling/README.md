## Objective
To design and simulate a 3:1 Multiplexer using Behavioral Modeling in Verilog.

## Description
A 3:1 Multiplexer selects one of three input signals (A, B, C) and transfers the selected input to the output (Y) based on two select lines (S1, S0).

## Truth Table

| S1 | S0 | Output (Y) |
|---|---|---|
| 0 | 0 | A |
| 0 | 1 | B |
| 1 | 0 | C |
| 1 | 1 | 0 |

## Verilog Concepts Used
- `always @(*)` – Combinational logic block.
- `case` statement – Selects the required input.
- `default` – Handles other or unknown select conditions.

## Testbench
- Applied different input combinations.
- Tested all four select combinations.
- Used `$monitor` to display input and output changes.
- Verified the output for each selection.

