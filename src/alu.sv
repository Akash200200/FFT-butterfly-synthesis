module alu(output logic [7:0] q,
			input logic [7:0] inp1, inp2,
			input logic sw);
logic signed [7:0] temp;
logic [8:0] result;

always_comb
begin
	if(sw)
		temp = ~inp2;
	else
		temp = inp2;
	result = {inp1, sw} + {temp, sw}; //concatinate the carry that comes by adding LSB 1 for subtraction
	//If you do temp = ~inp2 + 1 for 2's compl. Quartus generates another ALU for that
	q = result [8:1];
end
endmodule