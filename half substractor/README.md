# 1-Bit Half Subtractor Using Verilog

## Project Description

This project implements a **1-bit Half Subtractor** using Verilog HDL.

A half subtractor is a combinational logic circuit used to subtract one binary bit from another.

The operation performed is:

```text
A - B
```

The circuit produces two outputs:

* `Diff` — Difference
* `Borrow` — Borrow output

## Project Structure

```text
half-subtractor/
├── half_subtractor.v
├── half_subtractor_tb.v
└── README.md
```

## Inputs

| Input | Description |
| ----- | ----------- |
| `A`   | Minuend     |
| `B`   | Subtrahend  |

## Outputs

| Output   | Description       |
| -------- | ----------------- |
| `Diff`   | Difference output |
| `Borrow` | Borrow output     |

## Logic Equations

### Difference

```text
Diff = A XOR B
```

### Borrow

```text
Borrow = (~A) AND B
```

## Truth Table

| A | B | Diff | Borrow |
| - | - | ---- | ------ |
| 0 | 0 | 0    | 0      |
| 0 | 1 | 1    | 1      |
| 1 | 0 | 1    | 0      |
| 1 | 1 | 0    | 0      |

## Working Principle

### Case 1: A = 0, B = 0

```text
0 - 0 = 0
```

Therefore:

```text
Diff = 0
Borrow = 0
```

### Case 2: A = 0, B = 1

```text
0 - 1
```

A borrow is required.

Therefore:

```text
Diff = 1
Borrow = 1
```

### Case 3: A = 1, B = 0

```text
1 - 0 = 1
```

Therefore:

```text
Diff = 1
Borrow = 0
```

### Case 4: A = 1, B = 1

```text
1 - 1 = 0
```

Therefore:

```text
Diff = 0
Borrow = 0
```

## Expected Output

```text
Time = 0 ns  | A = 0 | B = 0 | Diff = 0 | Borrow = 0
Time = 10 ns | A = 0 | B = 1 | Diff = 1 | Borrow = 1
Time = 20 ns | A = 1 | B = 0 | Diff = 1 | Borrow = 0
Time = 30 ns | A = 1 | B = 1 | Diff = 0 | Borrow = 0
```

## Expected Waveform

```text
Time(ns)    0       10      20      30
            |        |       |       |

A           0        0       1       1
B           0        1       0       1

Diff        0        1       1       0
Borrow      0        1       0       0
```

## Simulation Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o half_subtractor_sim half_subtractor.v half_subtractor_tb.v
```

Run the simulation:

```bash
vvp half_subtractor_sim
```

## View Waveform Using GTKWave

The testbench generates:

```text
half_subtractor.vcd
```

Open it using:

```bash
gtkwave half_subtractor.vcd
```

Add the following signals:

```text
A
B
Diff
Borrow
```

## Applications

Half subtractors are basic building blocks used in:

* Digital arithmetic circuits
* Binary subtraction
* ALU design
* Digital computers
* Processor arithmetic units
* Larger subtractor circuits

## Conclusion

The 1-bit Half Subtractor successfully performs binary subtraction of two single-bit inputs.

The circuit produces the correct Difference and Borrow outputs for all four possible input combinations.

This project demonstrates the basic concept of binary subtraction using Verilog HDL.
