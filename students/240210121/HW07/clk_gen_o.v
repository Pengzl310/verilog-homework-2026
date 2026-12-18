module clk_gen(clk);
	output clk;
	reg clk;

	initial
	begin
		clk = 1'b0;
		forever #10 clk = ~clk;		// 周期 20 个时间单位，高、低电平各占一半
	end
endmodule
