`timescale 1ns/1ps
module block_b
(
	input r_clk,
	input r_rst_n,
	input empty,
	input [7:0] r_data,
	output reg r_en
);
always @(posedge r_clk or negedge r_rst_n)
begin
	if(!r_rst_n)
		r_en<=1'b0;
	else
	begin
		if(!empty)
			r_en<=1'b1;
		else
			r_en<=1'b0;
	end
end
endmodule
