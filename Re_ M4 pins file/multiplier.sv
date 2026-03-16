module multiplier(output logic signed [7:0] out,
					input logic [7:0] in1, in2);

logic signed [15:0] result;

always_comb
begin
	result = in1 * in2;
	out = result[14:7];
end			

endmodule