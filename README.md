# Carry Lookahead Adder (CLA)

## Overview
A high-speed 4-bit Carry Lookahead Adder (CLA) written in standard Verilog-2001. This module is a fundamental arithmetic building block designed to eliminate the inherent $O(n)$ propagation delay found in standard Ripple Carry Adders.

Instead of waiting for carry signals to ripple sequentially through each full adder stage, this design pre-calculates all carry bits simultaneously. By implementing a fully unrolled boolean logic matrix based on Generate (`G`) and Propagate (`P`) signals, the final sum and carry-out are resolved in constant $O(1)$ time, making it ideal for integration into high-frequency ALUs.

## Architecture Highlights
* **Propagate & Generate Network:** Independently evaluates bitwise XOR (`P`) and AND (`G`) states for incoming operands prior to carry evaluation.
* **Fully Unrolled Carry Logic:** The carry equations (`C1`, `C2`, `C3`, `Cout`) are expanded comprehensively at the RTL level. This prevents synthesis tools from inferring sequential rippling and guarantees a parallel combinational layout.
* **Cascadable Design:** The structural logic maps cleanly to standard cells and can be cascaded to form 16-bit, 32-bit, or 64-bit Lookahead architectures.

## Verification
The automated Verilog testbench (`cla_tb.v`) exhaustively checks the combinational paths against various arithmetic edge cases:
1. **Zero State:** Confirms standard initialization behavior.
2. **Carry Generation:** Verifies bit pairs that generate a hard carry out.
3. **Maximum Saturation:** Validates behavior when both operands are at their maximum bounds (`1111 + 1111`).
4. **Full Carry Propagation:** Tests the critical path by applying `A = 1111`, `B = 0000`, and `Cin = 1`. This proves the `Cin` correctly propagates through the entire `P` network directly into the `Cout` pin.
