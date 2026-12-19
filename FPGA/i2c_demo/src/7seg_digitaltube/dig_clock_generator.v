// This module convert a 50MHz clock to a proper clock signal for digital tube to use.

module dig_clock_generator(
    input CLK,
    input RSTn,
    output reg dig_clk
);

// freq(pwm_clk) = freq(CLK) / 8680;
// 5760 (960Hz * 6 lights)

reg [15:0] counter;
always @(posedge CLK or negedge RSTn) begin
    if(!RSTn) begin
        dig_clk <= 1'b0;
        counter <= 16'b0;
    end else begin
        if(counter == 16'd4340) begin // = 8680 / 2
            counter <= 16'b0;
            dig_clk <= !dig_clk;
        end else counter <= counter + 16'b1;
    end
end

endmodule