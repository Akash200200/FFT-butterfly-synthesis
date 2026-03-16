module controller(output logic en_tw, en_rew, en_imw, en_reb, en_imb, en_rea, en_ima, en_rey, en_imy, en_rez, en_imz, sw_m1, sw_m2, en_q1, en_q2, en_q3, en_q4, fn, en_temp1, en_temp2,
					output logic [1:0] sw_m3, sw_m4, sw_m5,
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
				sw_m5 <= 2'b00;
			else if(current_state == s12)
				sw_m5 <= 2'b01;
			else if(current_state == s14)
				sw_m5 <= 2'b10;
			else if(current_state == s16)
				sw_m5 <= 2'b11;
			current_state <= next_state;
		end

end

always_comb
begin
	en_rew = 0;
	en_imw = 0;
	en_rey = 0;
	en_imy = 0;
	en_rez = 0;
	en_imz = 0;
	en_rea = 0;
	en_reb = 0;
	en_ima = 0;
	en_imb = 0;
	sw_m1 = 1'b0;
	sw_m2 = 1'b0;
	en_q1 = 0;
	en_q2 = 0;
	en_q3 = 0;
	en_q4 = 0;
	fn = 1;
	en_temp1 = 0;
	en_temp2 = 0;
	sw_m3 = 2'b00;
	sw_m4 = 2'b00;
	en_tw = 0;
	next_state = current_state;
	
	unique casez(current_state)
	s0:	begin
		if(ready)
			next_state = s0;
		else
			next_state = s1;
	end
	s1:	begin
			if(ready)
				begin
					en_tw = 1;
					next_state = s2;
				end
			else
				next_state = s1;
		end
	s2:	begin
			if(ready == 0)
			begin
				en_rew = 1;
				en_imw = 1;
				next_state = s3;
			end
			else
				next_state = s2;
		end
	s3:	begin
			if(ready)
			begin
				en_reb = 1;
				next_state = s4;
			end
			else
				next_state = s3;
		end
	s4:	begin
			if(ready == 0)
			begin
				en_q1 = 1;	//reb * rew
				next_state = s5;
			end
			else
				next_state = s4;
			sw_m1 = 0;
			sw_m2 = 0;
		end
	s5:	begin
			if(ready)
			begin
				en_q2 = 0;	//reb * imw
				en_imb = 1;
				next_state = s6;
			end
			else
				next_state = s5;
			sw_m1 = 1;
			sw_m2 = 0;
		end
	s6:	begin
			if(ready == 0)
			begin
				en_q4 = 1;	//imb * imw
				next_state = s7;
			end
			else
				next_state = s6;
			
			sw_m1 = 1;
			sw_m2 = 1;
		end
	s7:	begin
			if(ready)
			begin
				en_q3 = 1;	//imb * rew
				en_temp1 = 1; // q1 - q4
				en_rea = 1;
				next_state = s8;
			end
			else
				next_state = s7;
				
			sw_m1 = 0;
			sw_m2 = 1;
			
			sw_m3 = 2'b00;
			sw_m4 = 2'b01;
			fn = 1;
		end
	s8:	begin
			if(ready == 0)
			begin
				en_rey = 1;	//rea + temp1 = rey
				next_state = s9;
			end
			else
				next_state = s8;
			
			sw_m3 = 2'b10;
			sw_m4 = 2'b10;
			fn = 0;
		end
	s9:	begin
			if(ready)
			begin
				en_ima = 1;
				en_temp2 = 1; //q2 + q3
				next_state = s10;				
			end
			else
				next_state = s9;
			
			sw_m3 = 2'b01;
			sw_m4 = 2'b00;
			fn = 0;
			
		end
	s10:begin
			if(ready == 0)
			begin
				en_imy = 1;
				next_state = s11;
			end
			else
				next_state = s10;
			
			sw_m3 = 2'b11;
			sw_m4 = 2'b11;
			fn = 0;
		end
	s11:begin
			if(ready)
			begin
				en_rez = 1;
				next_state = s12;
			end
			else
				next_state = s11;
			
			sw_m3 = 2'b10;
			sw_m4 = 2'b10;
			fn = 1;
		end
	s12:begin
			if(ready == 0)
			begin
				en_imz = 1;
				next_state = s13;
			end
			else
				next_state = s12;
			
			sw_m3 = 2'b11;
			sw_m4 = 2'b11;
			fn = 1;			
		end
	s13:begin
			if(ready)
			begin
				en_imz = 1;
				next_state = s14;
			end
			else
				next_state = s13;
		end
	s14:begin
			if(ready == 0)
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
			if(ready == 0)
				next_state = s0;
			else
				next_state = s16;
		end
	default: next_state = s0;
	
	endcase

end

endmodule