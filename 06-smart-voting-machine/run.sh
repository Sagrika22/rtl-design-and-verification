#!/bin/bash
verilator --binary --trace -Wno-fatal blocks.v smart_voting_machine.v voting_tb.v --top-module voting_tb
./obj_dir/Vvoting_tb
