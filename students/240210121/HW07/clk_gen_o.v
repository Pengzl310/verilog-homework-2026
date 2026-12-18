module clk_gen(clk);
	output clk;
	reg clk;

	initial
	begin
		clk = 1'b0;
		forever #10 clk = ~clk;		// 周期 20 个时间单位，高、低电平各占一半
	end
endmodule

module led_blink(clk, led1, led2);
	input clk;
	output led1, led2;
	reg led1, led2;
	reg [3:0] cnt1;				// led1 的分频计数器
	reg [4:0] cnt2;				// led2 的分频计数器

	initial
	begin
		cnt1 = 4'd0;
		cnt2 = 5'd0;
		led1 = 1'b0;
		led2 = 1'b0;
	end

	always @(posedge clk)			// led1 每 10 个时钟翻转一次
	begin
		if (cnt1 == 4'd9)
		begin
			cnt1 <= 4'd0;
			led1 <= ~led1;
		end
		else
			cnt1 <= cnt1 + 1'b1;
	end

	always @(posedge clk)			// led2 每 20 个时钟翻转一次，闪得更慢
	begin
		if (cnt2 == 5'd19)
		begin
			cnt2 <= 5'd0;
			led2 <= ~led2;
		end
		else
			cnt2 <= cnt2 + 1'b1;
	end
endmodule
