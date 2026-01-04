# VHDL Moving Window Integrator – Pan-Tompkins Algorithm

## Overview

This repository contains a **VHDL implementation of a Moving Window Integrator (MWI)**, corresponding to a fundamental stage of the **Pan-Tompkins algorithm** for **QRS complex detection** in electrocardiogram (ECG) signals.

The moving window integrator performs a **local temporal averaging** of the preprocessed ECG signal, providing information about both the **slope and width** of the QRS complex, which is essential for robust peak detection.

---

## Mathematical Model

The moving window integration implemented in this project is defined by the following discrete-time equation:

\[
y[n] = \frac{1}{N} \left( y[n] + y[n-1] + y[n-2] + \dots + y[n-N] \right)
\]

Where:
- \( y[n] \) is the input sample (typically the output of the squaring stage)
- \( N \) is the window length in samples
- \( y[n] \) is the integrated output sample

The normalization factor \( \frac{1}{N} \) can be efficiently implemented in hardware when \( N \) is a power of two, enabling division through arithmetic right shifts.

---

## Hardware Design Characteristics

- **Language**: VHDL  
- **Architecture**: Fully synchronous  
- **Arithmetic**: Fixed-point  
- **Operation**: Sliding window accumulation  
- **Window length**: Parameterizable (generic `N`)  
- **Scaling**: Division by `N` via right shift when applicable  
- **Optimization focus**:
  - Efficient reuse of registers
  - Reduced adder count using incremental accumulation
  - Low-latency operation
  - Compatibility with FPGA and ASIC implementations

---

## Project Structure

```text
├── MWI_biowear.vhd   # VHDL implementation of the moving window integrator
└── README.md         # Project documentation
```
