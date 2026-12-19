module button_debounce(
    input CLK,
    input RSTn,
    input button_in,
    output reg button_out
);


reg [23:0] timer;
reg last_state;

always @(posedge CLK or negedge RSTn) begin
    if(!RSTn) begin
        button_out <= 1'b1;
        last_state <= 1'b1;
        timer <= 24'b0;
    end else begin
        if(button_in) begin // Button up
            timer <= 24'b0; // Reset Timer
            button_out <= 1'b1; // Immediately Release the button.
            last_state <= 1'b1; // Store Button State.
        end else begin // Button down
            if(timer > 24'd7500000) begin // Hold for more than 7500000ticks (150ms), this is a valid click.
                if(last_state) begin // Button was not pressed before
                    button_out <= 1'b0; // Generate a "pressed" signal.
                    last_state <= 1'b0; // Update State.
                end else begin // This means the output signal was already driven lowed in one cycle. And the button was still not release.
                    button_out <= 1'b1; // Stop "pressed" signal.
                end
            end else begin // Hold for less than 15000000ticks, wait.
                timer <= timer + 24'd1;
            end
        end
    end
end

endmodule