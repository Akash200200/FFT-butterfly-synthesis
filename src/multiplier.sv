module multiplier(output logic signed [7:0] q,
				input logic [7:0] inp1, inp2);

logic signed [15:0] temp;
always_comb
begin
	temp = inp1 * inp2;
	q = temp[14:7]; //truncating
end			
endmodule