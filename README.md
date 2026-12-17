# RTL Basics - ALU and Sequence Detector

Two small projects I started with. Both are divided into small
modules + top, same style as my bigger projects.

## ALU

| File | What it does |
|---|---|
| `rtl/alu8.v` | top, selects output and makes flags |
| `rtl/alu_arith.v` | ADD and SUB, carry and overflow |
| `rtl/alu_logic.v` | AND, OR, XOR, NOT |
| `rtl/alu_shift.v` | shift left / right by 1 |

Ops: ADD, SUB, AND, OR, XOR, NOT, SHL, SHR.
Flags: zero, negative, carry, overflow.
Note: in SUB, carry = 1 means no borrow. I got confused in this
in starting, so comment is also there in code.

## Sequence detector

Detects "1011" in a serial stream, overlapping allowed.
Example: 1011011 should detect 2 times.

| File | What it does |
|---|---|
| `rtl/seq_detector_1011.v` | top, state register + output |
| `rtl/seq_detector_next.v` | next state logic only |

State name = bits matched till now, like S101 means we saw 1,0,1.
That naming made FSM very easy to write.

## Run

    make sim

## Result (from sim.log)

| Metric | Value |
|---|---|
| ALU checks | 2,512, 0 errors |
| Detector bits checked | 5,011, detections 532 (expected 532) |
| Total checks | 7,523, 0 errors |
