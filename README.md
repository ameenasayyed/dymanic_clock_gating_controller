# Dynamic Clock Gating Controller for Low-Power VLSI Design

## 📌 Project Overview

This project implements a Dynamic Clock Gating Controller using Verilog HDL to reduce unnecessary clock switching activity in digital circuits.

The design controls clock signals based on the activity of individual functional blocks. It compares normal clock operation with gated clock operation to study clock activity and power consumption.

## 🎯 Objectives

- Implement a dynamic clock gating controller using Verilog HDL.
- Reduce unnecessary clock switching in inactive blocks.
- Generate individual gated clock signals.
- Compare normal and gated clock behaviour.
- Analyze power consumption using Vivado.

## ⚙️ Design Architecture

The design consists of the following modules:

1. **Activity Controller:** Generates clock enable signals based on block activity.
2. **Clock Gating Cell:** Controls clock propagation based on enable signals.
3. **Register Bank:** Operates using gated clock signals.
4. **Normal Register Bank:** Operates using the original clock signal.
5. **Top Module:** Integrates all the design modules.

## 🔄 Working Principle

- The system receives a main clock and activity inputs.
- The activity controller generates corresponding clock enable signals.
- Clock gating cells control the clock signals supplied to individual register banks.
- Active blocks receive clock pulses.
- Inactive blocks have their clock switching suppressed.
- Normal and gated register banks are compared through simulation.

## 🧪 Simulation Results

The design was simulated using a Verilog testbench.

### Simulation Waveform

The waveform shows the behaviour of normal and gated clock signals along with the activity inputs and register outputs.

![Simulation Waveform](clock_gating_waveform.png)

## ⚡ Power Analysis

Power analysis was performed using Xilinx Vivado to compare normal clock and gated clock implementations.

### Normal Clock Power Report

![Normal Clock Power Report](nrml_clock_power_report.png)

### Gated Clock Power Report

![Gated Clock Power Report](gated_clock_power_report.png)

**Note:** Power consumption depends on the design, switching activity, constraints and implementation conditions. The reports are included for comparison.

## 🛠️ Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- GTKWave
- RTL Simulation
- Power Analysis

## 📂 Project Files

- `dynamic_clkgating.v` – Main design module
- `activity_controller.v` – Activity control logic
- `clock_gating_cell.v` – Clock gating logic
- `register_bank.v` – Gated register bank
- `nrml_register_bank.v` – Normal register bank
- `tb_dynamic_clock_gating.v` – Testbench

## 🚀 Future Improvements

- Improve clock gating control logic.
- Perform detailed power optimization.
- Explore synthesis-based clock gating implementation.
- Extend the design for larger digital systems.

## 👩‍💻 Author

**Munthaj Ameena Sayyed**

Electrical and Electronics Engineering

Rajiv Gandhi University of Knowledge and Technology, Nuzvid

---

