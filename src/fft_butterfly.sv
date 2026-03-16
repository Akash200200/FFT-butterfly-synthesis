module fft_butterfly(output logic [7:0] LED,
				input logic clk, reset, ready,
				input logic [7:0] sw_inp);

logic [2:0] q_tw;
logic [1:0] en_m3, en_m4, en_m5;

logic [7:0] rew, imw, q_rew, q_imw, q_reb, q_imb, outmux1, outmux2, q_mul, m1, m2, m3, m4, q_rea, q_ima, outmux3, outmux4, q_temp1, q_temp2, outalu, q_rez, q_imz, q_imy, q_rey;

logic en_m1, en_m2, se_tw, se_rew, se_imw, se_reb, se_imb, se_rea, se_ima, se_m1, se_m2, se_m3, se_m4, fn, se_temp1, se_temp2, se_imy, se_rez, se_imz, se_rey;


register #(3) tw(q_tw, sw_inp [2:0], clk, reset, se_tw);
twiddle t1(rew, imw, q_tw);

register r1(q_rew, rew, clk, reset, se_rew);	// storing rew
register r2(q_imw, imw, clk, reset, se_imw);	//storing imw

register r3(q_reb, sw_inp, clk, reset, se_reb);	//storing reb
register r4(q_imb, sw_inp, clk, reset, se_imb);	//storing imb

multi_MUX mux1(outmux1, q_rew, q_imw, en_m1);		//2:1 mux for selecting rew or imw
multi_MUX mux2(outmux2, q_reb, q_imb, en_m2);		//2:1 mux for selecting reb or imb

multiplier mul1(q_mul, outmux1, outmux2);		//b*tw

register r5(m1, q_mul, clk, reset, se_m1);		//m1 = reb * rew
register r6(m2, q_mul, clk, reset, se_m2);		//m2 = reb * imw
register r7(m3, q_mul, clk, reset, se_m3);		//m3 = imb * rew
register r8(m4, q_mul, clk, reset, se_m4);		//m4 = imb * imw

register r9(q_rea, sw_inp, clk, reset, se_rea);	//storing rea
register r10(q_ima, sw_inp, clk, reset, se_ima);	//storing ima

ALU_MUX mux3(outmux3, m1, m2, q_rea, q_ima, en_m3);	//4:1 mux for selecting m1, m2, rea, ima
ALU_MUX mux4(outmux4, m3, m4, q_temp1, q_temp2, en_m4);	//4:1 mux for selecting m3, m4, and feedback from alu

alu alu1(outalu, outmux3, outmux4, fn);			//Alu operations: fn->1 => add: fn->0 => sub

register r11(q_temp1, outalu, clk, reset, se_temp1);
register r12(q_temp2, outalu, clk, reset, se_temp2);

register r13(q_rey, outalu, clk, reset, se_rey);
register r14(q_imy, outalu, clk, reset, se_imy);
register r15(q_rez, outalu, clk, reset, se_rez);
register r16(q_imz, outalu, clk, reset, se_imz);

ALU_MUX m5(LED, q_rey, q_imy, q_rez, q_imz, en_m5);

controller c1(.*);

endmodule