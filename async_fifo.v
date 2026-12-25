`timescale 1ns/1ps
module async_fifo
#
(
	parameter DATA_WIDTH = 8,
	parameter ADDR_WIDTH = 3
)
(
	//write domain
	
	input w_clk,
	input w_rst_n,
	input w_en,
	input [DATA_WIDTH-1 : 0] w_data,
	output wire full,

	//read domain
	
	input r_clk,
	input r_rst_n,
	input r_en,
	output reg [DATA_WIDTH-1 :0]r_data,
	output wire empty

);

//Memory Declaration

reg [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1] ;

//Pointers Declaration

reg [ADDR_WIDTH : 0] b_wptr , b_wptr_next , b_rptr , b_rptr_next ;

reg [ADDR_WIDTH : 0] g_wptr , g_wptr_next , g_rptr , g_rptr_next ;

//Declaring Synchronizer outputs


reg [ADDR_WIDTH : 0]  wptr_sync1 , wptr_sync2 , rptr_sync1 , rptr_sync2 ;

//Synchronizer 1 (synchronizing g_rptr in write clock domain)

always @(posedge w_clk or negedge w_rst_n)
begin
	if(!w_rst_n)
	begin
		rptr_sync1<=0;
		rptr_sync2<=0;
	end
	else
	begin
		rptr_sync1<=g_rptr ;
		rptr_sync2<=rptr_sync1;
	end
end

//Synchronizer 2 (synchronizing g_wptr in read clock domain)

always @(posedge r_clk or negedge r_rst_n)
begin
	if(!r_rst_n)
	begin
		wptr_sync1<=0;
		wptr_sync2<=0;
	end
	else
	begin
		wptr_sync1<=g_wptr ;
		wptr_sync2<=wptr_sync1;
	end
end

//write logic

// next write pointer updation logic
// here it is combinational block bcz here we are just updating next write pointer

always @(*)
begin
	b_wptr_next=b_wptr;
	g_wptr_next=g_wptr;

	if(w_en && !full)
	begin
		b_wptr_next=b_wptr+1 ;
		g_wptr_next= ((b_wptr_next>>1) ^ (b_wptr_next)) ;
	end
end

//write pointer logic
//here it is sequential bcx we are storing write location in write pointer

always @(posedge w_clk or negedge w_rst_n)
begin
	if(!w_rst_n)
	begin
		b_wptr<=0;
		g_wptr<=0;
	end
	else
	begin
		b_wptr<=b_wptr_next;
		g_wptr<=g_wptr_next;
	end
end


//writing data in memory

always @(posedge w_clk)
begin
	if(w_en && ! full)
	begin
		mem[b_wptr[ADDR_WIDTH-1:0]] <= w_data ;
	end
end



//read logic

// next read pointer updation logic
// here it is combinational block bcz here we are just updating next read pointer

always @(*)
begin
	b_rptr_next=b_rptr;
	g_rptr_next=g_rptr;

	if(r_en && !empty)
	begin
		b_rptr_next=b_rptr+1 ;
		g_rptr_next= ((b_rptr_next>>1) ^ (b_rptr_next)) ;
	end
end

//read pointer logic
//here it is sequential bcx we are storing raed location in read pointer

always @(posedge r_clk or negedge r_rst_n)
begin
	if(!r_rst_n)
	begin
		b_rptr<=0;
		g_rptr<=0;
	end
	else
	begin
		b_rptr<=b_rptr_next;
		g_rptr<=g_rptr_next;
	end
end

//reading data from memory

always @(posedge r_clk or negedge r_rst_n)
begin
	if(!r_rst_n)
	begin
		r_data<=0;
	end

	else if(r_en && !empty)
	begin
		r_data<=mem[b_rptr[ADDR_WIDTH-1:0]];
	end
end

//empty condition

assign empty = (g_rptr == wptr_sync2 );           

//full condition

assign full = (
			g_wptr == { ~ rptr_sync2[ADDR_WIDTH:ADDR_WIDTH-1] , rptr_sync2[ADDR_WIDTH-2:0] }
	      );



endmodule



	






