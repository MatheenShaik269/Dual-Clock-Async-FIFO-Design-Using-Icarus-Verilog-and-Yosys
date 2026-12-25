`timescale 1ns/1ps
module top_tb();
	reg w_clk;
	reg w_rst_n;
	reg r_clk;
	reg r_rst_n;

top dut 
(
	.w_clk(w_clk),
	.w_rst_n(w_rst_n),
	.r_clk(r_clk),
	.r_rst_n(r_rst_n)
);

always #10 w_clk = ~w_clk ;
always #5  r_clk = ~r_clk ;

initial
begin
	$dumpfile("top_tb.vcd");
	$dumpvars();

	w_clk=0;
	r_clk=0;
	w_rst_n=0;
	r_rst_n=0;

	#20 w_rst_n=1;
	#100 r_rst_n=1;

	#300 $finish;
end
endmodule



