module testbench;

logic [7:0] sw_in;
logic ready, reset, clk;

logic [7:0] LED;

butterfly b1 (.*);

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
	sw_in = 8'b00000011;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_in = 8'b00000000;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_in = 8'b01110110;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_in = 8'b00110111;
	#20ns ready = 1;
	#20ns ready = 0;
	sw_in = 8'b10010111;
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