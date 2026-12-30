32-Bit GCD Accelerator — Architecture, Synthesis & OpenSTA Workflow

Overview

A 32-bit sequential hardware accelerator that computes the Greatest Common Divisor (GCD) of two unsigned inputs (A and B) 
using Euclid's repeated subtraction algorithm. The design uses a 3-state Finite State Machine (IDLE, RUN, DONE) in Verilog, 
is synthesized into gate-level standard cells (osu018) using Yosys, and undergoes Static Timing Analysis (STA) using OpenSTA.


Hardware Architecture
The module is organized into a Control Unit (FSM) and a 32-Bit Iterative Datapath operating synchronously on the rising edge of clk
with an asynchronous active-high rst

<img width="789" height="408" alt="image" src="https://github.com/user-attachments/assets/5993cdb9-798c-4c9d-9eac-154d3dcf1dec" />



1. Control Unit (3-State FSM)

• IDLE (2'd0): Keeps done = 0 and waits for start == 1. On assertion, latches inputs A and B into a_reg and b_reg and transitions to RUN.
• RUN (2'd1): Controls iterative subtraction until b_reg == 0. Once finished, captures a_reg into result, asserts done = 1, and moves to DONE.
• DONE (2'd2): Holds result and done = 1 until start drops back to 0 (!start), preventing accidental re-triggering before returning to IDLE.

2. Iterative Datapath

• Working Registers (a_reg, b_reg): 32-bit registers (DFFSR) that store intermediate operands across clock cycles.
• Comparator & Subtractors: Combinational logic checks b_reg == 0 and a_reg > b_reg, computing either a_reg - b_reg or b_reg - a_reg each cycle.
• Critical Timing Path: The combinational feedback loop from a_reg/b_reg through the 32-bit comparator and subtractor back into the flip-flop inputs forms the primary setup path analyzed by OpenSTA.


Step 1: Logic Synthesis (Yosys)

1. Elaboration & Generic Synthesis: read_verilog GCD.v and synth -top GCD convert behavioral RTL into generic logic gates.
2. Technology Mapping: dfflibmap and abc map sequential flip-flops (DFFSR) and combinational gates (AOI22X1, INVX1, etc.) to the osu018_stdcells.lib standard cell library.
3. Netlist Export: write_verilog -noattr GCD_netlist.v outputs the clean gate-level netlist.

Step 2: Static Timing Analysis (OpenSTA)

1. Load Design & Constraints: OpenSTA loads osu018_stdcells.lib, links GCD_netlist.v, and applies GCD.sdc (10 ns / 100 MHz clock period, input/output delays, transition slews, and 4 pF pin loads).
2. Timing Sign-Off: report_checks -path_delay min_max verifies worst-case setup (max) and hold (min) paths across register-to-register logic.

Repository Files

• GCD.v — 32-bit RTL Verilog source code.
• GCD_netlist.v — Synthesized gate-level Verilog netlist (osu018).
• GCD.sdc — Timing constraints file (10 ns clock period).
• timing_report.txt — OpenSTA timing path report (+0.37 ns hold slack MET).

## Tools & Technologies Used
* **Hardware Description Language:** Verilog HDL
* **Logic Synthesis:** Yosys (Open SYnthesis Suite)
* **Static Timing Analysis (STA):** OpenSTA
* **Standard Cell Library / PDK:** OSU 180nm (`osu018_stdcells.lib`)
* **Timing Constraints Format:** Synopsys Design Constraints (`.sdc`)
* **Schematic Visualization:** Graphviz / `xdot`
* **Environment:** Linux 
