module register #(parameter N=8)(output logic [N-1:0] q,
				input logic [N-1:0] in,
				input logic clk, reset, select);
				
always_ff@(posedge clk, negedge reset)
begin
	if(~reset)
		q <= '0;
	else if(select)
			q <= in;
	//else
end
endmodule
