module fifo (
  input  wire       wr_clk,
  input  wire       rd_clk,
  input  wire       rst,
  input  wire       wr_en,
  input  wire       rd_en,
  input  wire [7:0] wr_data,
  output reg  [7:0] rd_data,
  output reg        wr_full,
  output reg        rd_empty
);

  reg [7:0] mem [0:7];
  reg [2:0] wr_ptr, rd_ptr;

  // Write logic
  always @(posedge wr_clk or posedge rst) begin
    if (rst) begin
      wr_ptr <= 3'd0;
    end else if (wr_en && !wr_full) begin
      mem[wr_ptr] <= wr_data;
      wr_ptr      <= wr_ptr + 3'd1;
    end
  end

  // Read logic
  always @(posedge rd_clk or posedge rst) begin
    if (rst) begin
      rd_ptr  <= 3'd0;
      rd_data <= 8'd0;
    end else if (rd_en && !rd_empty) begin
      rd_data <= mem[rd_ptr];
      rd_ptr  <= rd_ptr + 3'd1;
    end
  end

  // Full and empty flag logic
  always @(*) begin
    wr_full  = ((wr_ptr + 3'd1) == rd_ptr);
    rd_empty = (wr_ptr == rd_ptr);
  end

endmodule

