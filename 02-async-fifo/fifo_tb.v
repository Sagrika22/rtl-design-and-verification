module fifo_tb;

  reg        wr_clk, rd_clk;
  reg        rst;
  reg        wr_en, rd_en;
  reg  [7:0] wr_data;
  wire [7:0] rd_data;
  wire       wr_full, rd_empty;

  initial begin
    wr_clk = 0;
    rd_clk = 0;
  end

  always #5 wr_clk = ~wr_clk;
  always #7 rd_clk = ~rd_clk;

  fifo uut (
    .wr_clk   (wr_clk),
    .rd_clk   (rd_clk),
    .rst      (rst),
    .wr_en    (wr_en),
    .rd_en    (rd_en),
    .wr_data  (wr_data),
    .rd_data  (rd_data),
    .wr_full  (wr_full),
    .rd_empty (rd_empty)
  );

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, fifo_tb);

    rst = 1;
    wr_en   = 0;
    rd_en   = 0;
    wr_data = 8'd0;

    #20;
    rst = 0;

    // Write 4 bytes into FIFO
    @(posedge wr_clk); wr_en = 1; wr_data = 8'hA1;
    @(posedge wr_clk); wr_data = 8'hB2;
    @(posedge wr_clk); wr_data = 8'hC3;
    @(posedge wr_clk); wr_data = 8'hD4;
    @(posedge wr_clk); wr_en   = 0;

    // Read 4 bytes from FIFO
    #20;
    @(posedge rd_clk); rd_en = 1;
    repeat (4) @(posedge rd_clk);
    rd_en = 0;

    #30 $finish;
  end

  // Consumes outputs so Verilator does not emit UNUSEDSIGNAL
  wire _unused_ok = 1'b0 && &{1'b0, rd_data, wr_full, rd_empty, 1'b0};

endmodule

