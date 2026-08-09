# 8-to-3 Encoder in Verilog

## Description

This project implements an **8-to-3 binary encoder** using Verilog HDL.

The encoder converts one active input out of 8 input lines into a corresponding 3-bit binary output.

## Input and Output

| Input      | Output |
| ---------- | ------ |
| `00000001` | `000`  |
| `00000010` | `001`  |
| `00000100` | `010`  |
| `00001000` | `011`  |
| `00010000` | `100`  |
| `00100000` | `101`  |
| `01000000` | `110`  |
| `10000000` | `111`  |

The `valid` output becomes `1` when exactly one valid input is active. For invalid inputs, `valid = 0`.

## Files

* `encoder.v` – Verilog design code
* `encoder_tb.v` – Verilog testbench

## Tools

* VS Code
* Verilog HDL
* Icarus Verilog / Vivado / ModelSim


