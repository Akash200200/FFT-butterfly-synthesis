module mux4_1(output logic [7:0] out,
				input logic [7:0] q1, q2, q3, q4,
				input logic [1:0] en);

always_comb
begin
	unique case(en)
	2'b00:	out = q1;
	2'b01:	out = q2;
	2'b10:	out = q3;
	2'b11:	out = q4;
	default: out = 0;
	
	endcase
end

endmodule