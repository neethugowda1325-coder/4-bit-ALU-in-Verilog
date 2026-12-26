Week 2 – 4-Bit Arithmetic Logic Unit (ALU)

Objective

To design and simulate a 4-bit ALU using Verilog HDL, supporting arithmetic, logical and shift operations.

Operations Implemented

Opcode| Operation
000| Addition
001| Subtraction
010| AND
011| OR
100| XOR
101| Left Shift
110| Right Shift
111| Default

Working Principle

The ALU uses a 3-bit opcode and a Verilog "case" statement to select the required operation. Arithmetic, logical and shift operations are performed on the 4-bit inputs, and the selected result is sent to the output.

Subtraction is implemented using two's complement:

"A - B = A + (~B) + 1"

Status Flags

- Zero Flag: Becomes 1 when the ALU result is zero.
- Carry Flag: Indicates carry-out during addition and follows the no-borrow convention during subtraction.
- Overflow Flag: Indicates signed arithmetic overflow.

Simulation and Verification

The ALU was simulated using Icarus Verilog on EDA Playground. All eight opcode combinations were tested, and the outputs and status flags were observed using EPWave waveforms.

Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave
- diagrams.net

Deliverables

- "alu.v" – ALU RTL implementation
- "block_diagram.png" – ALU architecture
- "README.md" – Project documentation
