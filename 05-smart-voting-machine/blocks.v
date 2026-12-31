// Block 1: 4:1 Multiplexer
module mux4to1 (
    input  wire [3:0] cand_in,
    input  wire [1:0] sel,
    output reg        vote_selected
);
    always @(*) begin
        case (sel)
            2'b00: vote_selected = cand_in[0]; // Candidate A
            2'b01: vote_selected = cand_in[1]; // Candidate B
            2'b10: vote_selected = cand_in[2]; // Candidate C
            2'b11: vote_selected = cand_in[3]; // Candidate D
            default: vote_selected = 1'b0;
        endcase
    end
endmodule

// Block 2: 2-to-4 Decoder
module decoder2to4 (
    input  wire [1:0] sel,
    input  wire       en,
    output reg  [3:0] cand_onehot
);
    always @(*) begin
        if (!en)
            cand_onehot = 4'b0000;
        else begin
            case (sel)
                2'b00: cand_onehot = 4'b0001; // Candidate A
                2'b01: cand_onehot = 4'b0010; // Candidate B
                2'b10: cand_onehot = 4'b0100; // Candidate C
                2'b11: cand_onehot = 4'b1000; // Candidate D
                default: cand_onehot = 4'b0000;
            endcase
        end
    end
endmodule

// Block 3: Vote Register (D Flip-Flop)
module vote_register (
    input  wire clk,
    input  wire rst,
    input  wire d_in,
    output reg  q_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q_out <= 1'b0;
        else
            q_out <= d_in;
    end
endmodule

// Block 4: Vote Counter
module vote_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire       inc,
    output reg  [7:0] total_votes
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            total_votes <= 8'd0;
        else if (inc)
            total_votes <= total_votes + 8'd1;
    end
endmodule

