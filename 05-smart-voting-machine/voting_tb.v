`timescale 1ns/1ps

module voting_tb;
    reg        clk;
    reg        rst;
    reg  [3:0] cand_in;
    reg  [1:0] sel;
    wire [3:0] cand_onehot;
    wire       vote_registered;
    wire [7:0] total_votes;

    smart_voting_machine dut (
        .clk             (clk),
        .rst             (rst),
        .cand_in         (cand_in),
        .sel             (sel),
        .cand_onehot     (cand_onehot),
        .vote_registered (vote_registered),
        .total_votes     (total_votes)
    );

    // 10ns clock period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("voting.vcd");
        $dumpvars(0, voting_tb);

        // Initialize and apply initial reset
        clk = 0;
        rst = 1;
        cand_in = 4'b0000;
        sel = 2'b00;
        #12 rst = 0;

        // Experiment 1: Select Candidate A (sel=00) and cast a vote
        #10 sel = 2'b00; cand_in = 4'b0001;
        #10 cand_in = 4'b0000; // Release button after 1 clock cycle
        #20 $display("Exp 1 - Candidate A voted | OneHot=%b | Total Votes=%0d", cand_onehot, total_votes);

        // Experiment 2: Select Candidate C (sel=10) and cast another vote
        #10 sel = 2'b10; cand_in = 4'b0100;
        #10 cand_in = 4'b0000; // Release button after 1 clock cycle
        #20 $display("Exp 2 - Candidate C voted | OneHot=%b | Total Votes=%0d", cand_onehot, total_votes);

        // Experiment 3: Apply reset and verify vote count returns to zero
        #10 rst = 1;
        #10 rst = 0;
        #10 $display("Exp 3 - After Reset       | OneHot=%b | Total Votes=%0d", cand_onehot, total_votes);

        #20 $finish;
    end
endmodule

