module twiddle (output logic [7:0] real_tw, img_tw,
		input logic [2:0] twf);

always_comb
begin
	unique case(twf)
		3'b000: begin
					real_tw = 8'b01111111;
					img_tw = 8'b0;
				end
		3'b001: begin
					real_tw = 8'b01011011;
					img_tw = 8'b10100110;
				end
		3'b010: begin
					real_tw = 8'b0;
					img_tw = 8'b10000000;
				end
		3'b011: begin
					real_tw = 8'b10100110;
					img_tw = 8'b10100110;
				end
		3'b100: begin
					real_tw = 8'b10000000;
					img_tw = 8'b0;
				end
		3'b101: begin
					real_tw = 8'b10100110;
					img_tw = 8'b01011011;
				end
		3'b110: begin
					real_tw = 8'b0;
					img_tw = 8'b01111111;
				end
		3'b111: begin
					real_tw = 8'b01011011;
					img_tw = 8'b01011011;
				end
		default:begin
					real_tw = 8'b00000000;
					img_tw = 8'b00000000;
				end
	endcase
end
endmodule