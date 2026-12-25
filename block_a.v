`timescale 1ns/1ps
module block_a
(
	input w_clk,
	input w_rst_n,
	input full,
	output reg w_en,
	output reg [7:0]w_data
);
reg [7:0] count=0;
always @(posedge w_clk or negedge w_rst_n)
begin
	if(!w_rst_n)
	begin
		w_en<=1'b0;
		w_data<=8'h0;
	end
	else
	begin
		if(!full)
		begin
			w_en<=1'b1;
			w_data<=count;
			count<=count+1;
		end
		else
		begin
			w_en<=1'b0;
			count<=0;
		end
	end
end
endmodule
