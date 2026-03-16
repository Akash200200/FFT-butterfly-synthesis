module ALU_MUX (output logic [7:0] q,
			input logic [7:0] m1, m2, m3, m4,
			input logic [1:0] select);

always_comb
begin
	unique case(select)
	2'b00:	q = m1;
	2'b01:	q = m2;
	2'b10:	q = m3;
	2'b11:	q = m4;
	default: q = 0; //always make a default state or else quartus will give a error. Also a good practice.
	endcase
end
endmodule