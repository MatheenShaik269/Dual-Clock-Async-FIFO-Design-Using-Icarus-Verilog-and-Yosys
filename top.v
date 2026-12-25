`timescale 1ns/1ps
module top
(
	input w_clk,
	input w_rst_n,
	
	input r_clk,
	input r_rst_n
);

wire full;
wire w_en;
wire [7:0] w_data;

block_a dut
(
	.w_clk(w_clk),
	.w_rst_n(w_rst_n),
	.w_en(w_en),
	.w_data(w_data),
	.full(full)
);

wire r_en;
wire [7:0] r_data;
wire empty;

async_fifo sut
(
	.w_clk(w_clk),
	.w_rst_n(w_rst_n),
	.r_clk(r_clk),
	.r_rst_n(r_rst_n),
	.w_data(w_data),
	.w_en(w_en),
	.r_en(r_en),
	.full(full),
	.empty(empty),
	.r_data(r_data)
);

block_b uut
(
	.r_clk(r_clk),
	.r_rst_n(r_rst_n),
	.empty(empty),
	.r_data(r_data),
	.r_en(r_en)
);

endmodule



