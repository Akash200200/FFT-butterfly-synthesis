module controller(output logic se_tw, se_rew, se_imw, se_reb, se_imb, se_rea, se_ima, se_rey, se_imy, se_rez, se_imz, en_m1, en_m2, se_m1, se_m2, se_m3, se_m4, fn, se_temp1, se_temp2,
					output logic [1:0] en_m3, en_m4, en_m5,
					input logic clk, reset, ready);

typedef enum logic [4:0] {s0, s1, s2, s3, s4, s5, s6, s7 ,s8, s9, s10, s11, s12, s13, s14, s15, s16, s17, s18, s19, s20} state;
state next_state, current_state;

always_ff@(posedge clk, negedge reset)
begin
		if(~reset)
		begin
			current_state <= s0;
		end
		else
		begin
			if(current_state == s10)
				en_m5 <= 2'b00;
			else if(current_state == s12)
				en_m5 <= 2'b01;
			else if(current_state == s14)
				en_m5 <= 2'b10;
			else if(current_state == s16)
				en_m5 <= 2'b11;
			current_state <= next_state;
		end
end

always_comb
begin
	fn = 1;
	se_temp1 = 0;
	se_temp2 = 0;
	en_m3 = 2'b00;
	en_m4 = 2'b00;
	se_tw = 0;
	en_m1 = 1'b0;
	en_m2 = 1'b0;
	se_m1 = 0;
	se_m2 = 0;
	se_m3 = 0;
	se_m4 = 0;
	se_rew = 0;
	se_imw = 0;
	se_rey = 0;
	se_imy = 0;
	se_rez = 0;
	se_imz = 0;
	se_rea = 0;
	se_reb = 0;
	se_ima = 0;
	se_imb = 0;
	next_state = current_state;
	
	unique case(current_state)
	s0:	begin
		if(ready)
			next_state = s0;
		else
			next_state = s1;
	end
	s1:	begin
			if(ready)
				begin
					se_tw = 1;
					next_state = s2;
				end
			else
				next_state = s1;
		end
	s2:	begin
			if(!ready)
			begin
				se_imw = 1;
				se_rew = 1;
				next_state = s3;
			end
			else
				next_state = s2;
		end
	s3:	begin
			if(ready)
			begin
				se_reb = 1;
				next_state = s4;
			end
			else
				next_state = s3;
		end
	s4:	begin
			if(!ready)
			begin
				se_m1 = 1;	//reb * rew
				next_state = s5;
			end
			else
				next_state = s4;
			en_m2 = 0;
			en_m1 = 0;
		end
	s5:	begin
			if(ready)
			begin
				se_m2 = 0;	//reb * imw
				se_imb = 1;
				next_state = s6;
			end
			else
				next_state = s5;
			en_m1 = 1;
			en_m2 = 0;
		end
	s6:	begin
			if(!ready)
			begin
				se_m4 = 1;	//imb * imw
				next_state = s7;
			end
			else
				next_state = s6;
			en_m2 = 1;			
			en_m1 = 1;
		end
	s7:	begin
			if(ready)
			begin
				se_m3 = 1;	//imb * rew
				se_temp1 = 1; // m1 - m4
				se_rea = 1;
				next_state = s8;
			end
			else
				next_state = s7;	
			en_m1 = 0;
			en_m2 = 1;
			fn = 1;
			en_m3 = 2'b00;
			en_m4 = 2'b01;
		end
	s8:	begin
			if(!ready)
			begin
				se_rey = 1;	//rea + temp1 = rey
				next_state = s9;
			end
			else
				next_state = s8;
			fn = 0;			
			en_m3 = 2'b10;
			en_m4 = 2'b10;
		end
	s9:	begin
			if(ready)
			begin
				se_ima = 1;
				se_temp2 = 1; //m2 + m3
				next_state = s10;				
			end
			else
				next_state = s9;
			fn = 0;		
			en_m3 = 2'b01;
			en_m4 = 2'b00;
		end
	s10:begin
			if(!ready)
			begin
				se_imy = 1;
				next_state = s11;
			end
			else
				next_state = s10;
			
			en_m3 = 2'b11;
			en_m4 = 2'b11;
			fn = 0;
		end
	s11:begin
			if(ready)
			begin
				se_rez = 1;
				next_state = s12;
			end
			else
				next_state = s11;
			fn = 1;			
			en_m3 = 2'b10;
			en_m4 = 2'b10;
		end
	s12:begin
			if(!ready)
			begin
				se_imz = 1;
				next_state = s13;
			end
			else
				next_state = s12;
			fn = 1;				
			en_m3 = 2'b11;
			en_m4 = 2'b11;
		end
	s13:begin
			if(ready)
			begin
				se_imz = 1;
				next_state = s14;
			end
			else
				next_state = s13;
		end
	s14:begin
			if(!ready)
			begin
				next_state = s15;
			end
			else
				next_state = s14;
		end
	s15:begin
			if(ready)
			begin
				next_state = s16;
			end
			else
				next_state = s15;
		end
	s16:begin
			if(!ready)
				next_state = s0;
			else
				next_state = s16;
		end
	default: next_state = s0;
	endcase

end
endmodule