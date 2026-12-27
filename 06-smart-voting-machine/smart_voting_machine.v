module smart_voting_machine (
    input  wire       clk,
    input  wire       rst,
    input  wire [3:0] cand_in,
    input  wire [1:0] sel,
    output wire [3:0] cand_onehot,
    output wire       vote_registered,
    output wire [7:0] total_votes
);
    wire mux_out;

    // Instantiate Block 1: 4:1 MUX
    mux4to1 u_mux (
        .cand_in       (cand_in),
        .sel           (sel),
        .vote_selected (mux_out)
    );

    // Instantiate Block 2: 2-to-4 Decoder
    decoder2to4 u_decoder (
        .sel         (sel),
        .en          (mux_out),
        .cand_onehot (cand_onehot)
    );

    // Instantiate Block 3: Vote Register
    vote_register u_reg (
        .clk   (clk),
        .rst   (rst),
        .d_in  (mux_out),
        .q_out (vote_registered)
    );

    // Instantiate Block 4: Vote Counter
    vote_counter u_counter (
        .clk         (clk),
        .rst         (rst),
        .inc         (vote_registered),
        .total_votes (total_votes)
    );
endmodule

