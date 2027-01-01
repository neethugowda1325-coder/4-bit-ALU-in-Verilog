# Week 3: Self-Checking ALU Testbench

## Project Overview
This project implements exhaustive verification of a 4-bit Arithmetic Logic Unit (ALU) using a self-checking Verilog testbench.

The testbench automatically compares the actual ALU outputs against independently calculated expected outputs using a reference model.

## ALU Specifications
- Input A: 4 bits
- Input B: 4 bits
- Opcode: 3 bits
- Total possible combinations: 2048

## Supported Operations

| Opcode | Operation |
|--------|-----------|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Logical Left Shift |
| 110 | Logical Right Shift |
| 111 | Default (Zero Output) |

## Verification Methodology

1. Created a reference model inside the testbench.
2. Implemented three nested for loops.
3. Tested all 2048 input and opcode combinations.
4. Compared all four outputs:
   - ALU Output
   - Zero Flag
   - Carry Flag
   - Overflow Flag
5. Counted mismatches automatically.
6. Generated a final PASS/FAIL report.

## Simulation Results

- Total test cases: 2048
- Total mismatches: 0
- Verification status: PASS

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog Simulator

## What I Learned

- Writing self-checking testbenches.
- Developing reference models.
- Exhaustive functional verification.
- Using nested loops for automated testing.
- Detecting mismatches through output comparisons.
- Understanding automated PASS/FAIL reporting.

## Conclusion

Successfully implemented an exhaustive self-checking testbench for a 4-bit ALU. All 2048 combinations were tested with zero mismatches.
