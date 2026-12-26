Week 1 – Full Adder and 4-Bit Ripple Carry Adder

Objective

To design and simulate a 1-bit Full Adder and a 4-bit Ripple Carry Adder using Verilog HDL.

Implementation

- Designed a 1-bit Full Adder using Verilog.
- Connected four Full Adders to construct a 4-bit Ripple Carry Adder.
- Implemented Sum and Carry generation.

Working Principle

The Full Adder takes three inputs (A, B and Cin) and produces Sum and Carry outputs.

In the 4-bit Ripple Carry Adder, the carry output of each stage is connected to the carry input of the next stage. The carry propagates sequentially from FA0 (LSB) through FA1, FA2 and FA3 (MSB). The final stage generates the output carry (Cout).

Simulation and Verification

- Simulated using Icarus Verilog on EDA Playground.
- Used a testbench to verify the Full Adder and 4-bit Ripple Carry Adder.
- Tested all 512 possible input combinations.
- Observed Sum and Carry signals using EPWave waveforms.

Tools Used

Verilog HDL, EDA Playground, Icarus Verilog and EPWave.

Deliverables

- "full_adder.v"
- "ripple_adder4.v"
- "tb_full_adder4.v"
- Simulation waveform screenshots
