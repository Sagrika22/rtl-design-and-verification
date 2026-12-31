# Smart Voting Machine (Hierarchical RTL)

A hierarchical digital voting system built in Verilog by integrating four reusable IP blocks to select, decode, register, and count votes across four candidates.

## Architecture & IP Blocks

* **4:1 Multiplexer (`mux4to1`)** – Selects the active candidate input line based on the 2-bit selection signal (`sel`).
* **2-to-4 Decoder (`decoder2to4`)** – Generates a 4-bit one-hot candidate output (`cand_onehot`) when a vote is enabled.
* **Vote Register (`vote_register`)** – Positive-edge-triggered D Flip-Flop that registers a valid vote on the clock edge.
* **Vote Counter (`vote_counter`)** – 8-bit sequential counter that increments total votes on each registered vote and clears on `rst`.

## Verification Experiments (Verilator & GTKWave)

1. **Candidate A Vote (`sel = 2'b00`):** Asserts `cand_in[0]`, verifies one-hot decoding, and increments `total_votes` to `1`.
2. **Candidate C Vote (`sel = 2'b10`):** Asserts `cand_in[2]`, verifies one-hot decoding, and increments `total_votes` to `2`.
3. **System Reset (`rst = 1`):** Clears the registered vote state and resets `total_votes` back to `0`.

## Files

* `blocks.v` – Reusable RTL modules (`mux4to1`, `decoder2to4`, `vote_register`, `vote_counter`)
* `smart_voting_machine.v` – Top-level structural integration module
* `voting_tb.v` – Self-checking Verilator testbench
* `run.sh` – Compilation and simulation script
* `view.gtkw` – Pre-configured GTKWave signal layout

## Tools Used

* **Hardware Description Language:** Verilog HDL
* **Simulation & Compilation:** Verilator
* **Waveform Debugging:** GTKWave
* **Automation & Environment:** Linux Bash Shell, GVim
