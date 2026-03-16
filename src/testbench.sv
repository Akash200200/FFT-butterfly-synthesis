module testbench;

logic [7:0] sw_inp;
logic ready, reset, clk;
logic [7:0] LED;

fft_butterfly b1 (.*);

initial
begin
	clk = 0;
	forever #5 clk = ~clk;
end

initial
begin
	reset = 0;
	#20ns reset = 1;
	ready = 1;
	#20ns ready = 0;
	sw_inp = 8'b00000001;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_inp = 8'b00011000;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_inp = 8'b01111110;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_inp = 8'b00000111;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_inp = 8'b10010111;
	#20ns ready = 1;

	#20ns ready = 0;
	#20ns ready = 1;
	
	#20ns ready = 0;
	#20ns ready = 1;
	
	#20ns ready = 0;
	#20ns ready = 1;
	#20ns ready = 0;
	#20ns ready = 1;
	#20ns ready = 0;
	#20ns ready = 1;
	
	#20ns reset = 0;
end

endmodule