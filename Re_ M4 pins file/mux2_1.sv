module mux2_1(output logic [7:0] out,
				input logic [7:0] q1, q2,
				input logic en);

always_comb
begin
	if(en == 0)
		out = q1;
	else
		out = q2;
end

endmodule
