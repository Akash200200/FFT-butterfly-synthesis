module multi_MUX (output logic [7:0] q,
				input logic [7:0] inp1, inp2,
				input logic select);

always_comb
begin
	if(!select)
		q = inp1;
	else
		q = inp2;
end
endmodule
