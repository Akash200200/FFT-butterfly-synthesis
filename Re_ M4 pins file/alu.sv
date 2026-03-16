module alu(output logic [7:0]out,
			input logic [7:0] in1, in2,
			input logic sw);
logic signed [7:0] in2s;
logic [8:0] result;

always_comb
begin
	if(sw)
		in2s = ~in2;
	else
		in2s = in2;
	result = {in1, sw} + {in2s, sw};
	
	out = result [8:1];
end

endmodule