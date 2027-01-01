# VLSI Digital Design & RTL-to-GDSII Flow

A personal engineering logbook and repository of digital RTL designs, verification testbenches, static timing analysis (STA) runs, and complete RTL-to-GDSII physical design flows using open-source EDA tools on the **SkyWater 130nm (`sky130A`) PDK**.

---

## Repository Structure

| Folder | Project / Module | Focus Area | Key Tools & Artifacts |
| :--- | :--- | :--- | :--- |
| **`01-riscv-axi-soc-subsystem`** | RISC-V AXI SoC Subsystem | SoC Architecture & Bus Interconnect | Verilog RTL, AXI protocol interfacing, simulation |
| **`02-async-fifo`** | Asynchronous FIFO | Multi-Clock Domain Crossing (CDC) | Gray-code pointers, empty/full flag generation, testbench |
| **`03-uart-transceiver`** | UART Transceiver | Serial Communication Protocol | Baud-rate generator, TX/RX FSMs, verification testbench |
| **`04-clock-reset-synchronizers`** | Clock & Reset Synchronizers | CDC & Reset Recovery | Two-stage flip-flop synchronizers, metastability mitigation |
| **`05-smart-voting-machine`** | Smart Voting Machine | Finite State Machine (FSM) Design | Control logic, candidate tallying, RTL testbench |
| **`06-synthesized-4bit-counter`** | Synthesized 4-Bit Counter | Logic Synthesis | Verilog RTL, gate-level netlist (`Yosys`), cell statistics |
| **`07-gcd-sta`** | GCD Static Timing Analysis | Timing Constraints & Slack Analysis | `GCD.v`, `GCD.sdc`, `OpenSTA` unconstrained/constrained path reports |
| **`08-decoder-openlane`** | Decoder Physical Flow | OpenLane Physical Design Basics | `config.json`, floorplan, placement, routing |
| **`09-openlane-spm-rtl-to-gdsii`** | Serial-Parallel Multiplier (`SPM`) | Full End-to-End RTL-to-GDSII | `spm.v`, `spm.sdc`, `pin_order.cfg`, CTS, routing, DRC/LVS sign-off, `.gds` |

---

## EDA Toolchain & PDK

* **RTL Simulation & Waveform Viewing:** Verilator, Icarus Verilog, GTKWave
* **Logic Synthesis:** Yosys
* **Static Timing Analysis (STA):** OpenSTA
* **Place & Route (RTL-to-GDSII):** OpenLane / OpenROAD
* **Physical Verification & Layout Inspection:** KLayout, Magic, Netgen (DRC & LVS)
* **Process Design Kit:** SkyWater 130nm (`sky130A`)

---

## Quick Reference: Key File Formats Used

* **`.v`** — Behavioral RTL source code and post-synthesis / post-layout gate-level netlists.
* **`.sdc`** — Synopsys Design Constraints defining clock period (`create_clock`), input/output delays, and pin loads.
* **`config.json`** — OpenLane recipe specifying die/core area, utilization, clock settings, PDN pitch, and routing layers.
* **`pin_order.cfg`** — Custom I/O pin placement constraints around the chip boundary.
* **`.def` / `.gds`** — Placed/routed physical design exchange files and final foundry-ready GDSII mask layouts.

---

## How to Add Future Labs

1. Create a numbered folder (`10-<project-name>`).
2. Include clean source files (`.v`, `.sdc`, `config.json`), key reports (timing, synthesis stats, DRC/LVS), and layout screenshots.
3. Keep temporary build/waveform binaries (`obj_dir/`, `*.vcd`) excluded via `.gitignore`.
