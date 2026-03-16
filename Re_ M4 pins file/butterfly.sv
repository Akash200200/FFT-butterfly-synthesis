module butterfly(output logic [7:0] LED,
					input logic clk, reset, ready,
					input logic [7:0] sw_in);

logic [7:0] rew, imw, q_rew, q_imw, q_reb, q_imb, outmux1, outmux2, outmul, q1, q2, q3, q4, q_rea, q_ima, outmux3, outmux4, q_temp1, q_temp2, outalu, q_rez, q_imz, q_imy, q_rey;
logic sw_m1, sw_m2, en_tw, en_rew, en_imw, en_reb, en_imb, en_rea, en_ima, en_q1, en_q2, en_q3, en_q4, fn, en_temp1, en_temp2, en_imy, en_rez, en_imz, en_rey;
logic [1:0] sw_m3, sw_m4, sw_m5;
logic [2:0] q_tw;

register #(3) tw(q_tw, sw_in [2:0], clk, reset, en_tw);
tf t1(rew, imw, q_tw);

register r1(q_rew, rew, clk, reset, en_rew);	// storing rew
register r2(q_imw, imw, clk, reset, en_imw);	//storing imw

register r3(q_reb, sw_in, clk, reset, en_reb);	//storing reb
register r4(q_imb, sw_in, clk, reset, en_imb);	//storing imb

mux2_1 m1(outmux1, q_rew, q_imw, sw_m1);		//2:1 mux for selecting rew or imw
mux2_1 m2(outmux2, q_reb, q_imb, sw_m2);		//2:1 mux for selecting reb or imb

multiplier mul1(outmul, outmux1, outmux2);		//b*tw

register r5(q1, outmul, clk, reset, en_q1);		//q1 = reb * imw
register r6(q2, outmul, clk, reset, en_q2);		//q2 = reb * imw
register r7(q3, outmul, clk, reset, en_q3);		//q3 = imb * rew
register r8(q4, outmul, clk, reset, en_q4);		//q4 = imb * imw

register r9(q_rea, sw_in, clk, reset, en_rea);	//storing rea
register r10(q_ima, sw_in, clk, reset, en_ima);	//storing ima

mux4_1 m3(outmux3, q1, q2, q_rea, q_ima, sw_m3);	//4:1 mux for selecting q1, q2, rea, ima
mux4_1 m4(outmux4, q3, q4, q_temp1, q_temp2, sw_m4);	//4:1 mux for selecting q3, q4, and feedback from alu

alu alu1(outalu, outmux3, outmux4, fn);			//Alu operations: fn->1 => add: fn->0 => sub

register r11(q_temp1, outalu, clk, reset, en_temp1);
register r12(q_temp2, outalu, clk, reset, en_temp2);

register r13(q_rey, outalu, clk, reset, en_rey);
register r14(q_imy, outalu, clk, reset, en_imy);
register r15(q_rez, outalu, clk, reset, en_rez);
register r16(q_imz, outalu, clk, reset, en_imz);

mux4_1 m5(LED, q_rey, q_imy, q_rez, q_imz, sw_m5);

controller c1(.*);

endmodule