module top_tb;
	wire clk;
	wire led1, led2;

	clk_gen u_clk(clk);
	led_blink u_led(clk, led1, led2);

	initial
	begin
		$dumpfile("wave.vcd");
		$dumpvars(0, top_tb);
		#1600 $finish;
	end
endmodule
