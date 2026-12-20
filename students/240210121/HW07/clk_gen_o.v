`timescale 1ns/1ps
module clk_gen(clk);
	output clk;
	reg clk;

	initial
		clk = 1'b0;

	always #10 clk = ~clk;			// 周期 20ns，高、低电平各占一半
endmodule

module led_blink(clk, led_fast, led_slow);
	input clk;
	output led_fast, led_slow;
	reg led_fast, led_slow;
	reg [3:0] cnt_fast;			// 快闪计数器
	reg [5:0] cnt_slow;			// 慢闪计数器

	initial
	begin
		cnt_fast = 4'd0;
		cnt_slow = 6'd0;
		led_fast = 1'b0;
		led_slow = 1'b0;
	end

	always @(posedge clk)			// 每 5 个时钟翻转一次，快闪
	begin
		if (cnt_fast == 4'd4)
		begin
			cnt_fast <= 4'd0;
			led_fast <= ~led_fast;
		end
		else
			cnt_fast <= cnt_fast + 4'd1;
	end

	always @(posedge clk)			// 每 50 个时钟翻转一次，慢闪
	begin
		if (cnt_slow == 6'd49)
		begin
			cnt_slow <= 6'd0;
			led_slow <= ~led_slow;
		end
		else
			cnt_slow <= cnt_slow + 6'd1;
	end
endmodule
