## Objective
To understand and implement stuck-at-0 and stuck-at-1 faults in a combinational logic circuit using Verilog HDL.

## Boolean Expression

Y = (A & ~B) | (C & D & E)

Internal nodes:

- P = A & ~B
- Q = C & D & E

## Fault Models

**Stuck-at-0 (SA0):**

The internal node P is permanently fixed at logic 0.

SA0P = 0 | Q = Q

**Stuck-at-1 (SA1):**

The internal node P is permanently fixed at logic 1.

SA1P = 1 | Q = 1

## Design
Implemented a combinational circuit with:
- Fault-free output (Y)
- Stuck-at-0 output (SA0P)
- Stuck-at-1 output (SA1P)

## Testbench
- Tested all 32 possible input combinations.
- Used a for loop to generate input combinations.
- Used $monitor to observe outputs.
- Used conditional statements to detect faults.

## Expected Test Vectors

| Fault | Test Vector | Good Output | Faulty Output |
|---|---|---|---|
| SA0 | 10000 | 1 | 0 |
| SA1 | 11000 | 0 | 1 |

## Result
Successfully implemented and simulated stuck-at-0 and stuck-at-1 fault models using Verilog HDL.

## Concepts Learned
- Fault modeling
- Stuck-at faults
- Fault activation
- Fault propagation
- Test vector generation
- Combinational circuit verification

**Tools:** Verilog HDL, Vivado Simulator
