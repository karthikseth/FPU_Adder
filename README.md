# 32-bit IEEE-754 Floating Point Adder

## Overview
This project implements a 32-bit single-precision floating-point adder in Verilog. It handles the core stages of IEEE-754 addition, including unpacking, exponent alignment, and normalization.

## Hardware Logic Flow
1. **Unpack:** Extract sign, exponent, and mantissa.
2. **Hidden Bit:** Handle implicit leading 1s.
3. **Align:** Shift mantissa based on exponent difference.
4. **Add:** Sum the aligned mantissas.
5. **Normalize:** Adjust result and exponent to maintain format.



## Simulation Results
Verified in Vivado. The waveform below shows the successful addition of `5.0 + 0.0`.
![Simulation Waveform](docs/Waveform.png)