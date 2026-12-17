# RTL Basics: ALU + Sequence Detector
- `rtl/alu.v`: 8-bit ALU (ADD/SUB/AND/OR/XOR/NOT/SHL/SHR) with
  zero/negative/carry/overflow flags
- `rtl/seq_detector.v`: overlapping "1011" Moore FSM detector

## Verification
ALU: all 8 ops x 8x8 corner-operand pairs + 2,000 random vectors vs
reference model. Detector: directed overlapping stream + 5,000 random
bits vs shift-register reference.

## Run
    make sim        # Icarus Verilog

## Measured results (Icarus Verilog 12.0, see sim.log)
| Metric | Value |
|---|---|
| ALU checks | 2,512, 0 errors |
| Sequence bits checked | 5,011; detections 532 = expected 532 |
| Total checks | 7,523, 0 errors |
