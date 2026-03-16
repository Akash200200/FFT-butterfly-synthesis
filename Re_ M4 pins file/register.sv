module register #(parameter N=8)(output logic [N-1:0] out,
				input logic [N-1:0] in,
				input logic clk, reset, en);
				
always_ff@(posedge clk, negedge reset)
begin
	if(~reset)
		out <= '0;
	else if(en)
			out <= in;
	//end
		
end

endmodule
