# RTL Basics - ALU and Sequence Detector

Two small projects I started with. Both are divided into small modules + top, same style as my bigger projects.

## ALU

| File | What it does |
|---|---|
| `rtl/alu8.v` | top, selects output and makes flags |
| `rtl/alu_arith.v` | ADD and SUB, carry and overflow |
| `rtl/alu_logic.v` | AND, OR, XOR, NOT |
| `rtl/alu_shift.v` | shift left / right by 1 |

Ops: ADD, SUB, AND, OR, XOR, NOT, SHL, SHR. Flags: zero, negative, carry, overflow. Note: in SUB, carry = 1 means no borrow.

## Sequence detector (1011)

| File | What it does |
|---|---|
| `rtl/seq_detector_1011.v` | top, state register + output |
| `rtl/seq_detector_next.v` | next-state logic, overlapping allowed |

Moore FSM. Overlapping means 1011011 gives two detections.

## Run

```
make sim
```

Testbench: `tb/tb_basics.v`

## Result

- ALU checked exhaustively for ADD/SUB and all ops, flags checked
- Sequence detector checked with directed + random streams
- Total checks: 7,523
- Errors: 0
