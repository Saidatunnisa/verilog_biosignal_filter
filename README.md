# verilog_biosignal_f
# Verilog RTL 4-Tap Moving-Average Biosignal Filter

Synthesizable 16-bit 4-tap Moving Average FIR filter in Verilog HDL for suppressing high-frequency motion noise in wearable biosignals (PPG / accelerometer).

## Key Features
- **Streaming Interface:** `valid_in` / `valid_out` handshake at 1 sample per clock cycle (100 MHz testbench).
- **Zero-Multiplier Scaling:** Uses 18-bit (`WIDTH+2`) overflow-safe summation and bit-shift division (`>> 2`).
- **Verification:** Self-checking testbench with transient spike injection (`400` noise spike suppressed), verified in Icarus Verilog and EPWave.

## Files
- `moving_avg_filter.v` — Parameterized RTL filter module
- `tb_moving_avg.v` — Testbench with simulated noisy sensor trace
