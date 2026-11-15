module led (
    input CLK,
    input RSTn,
    output w_ledG,
    output w_ledR,
    output w_ledIR
);
    reg ledG;
    reg ledR;
    reg ledIR;
    reg [23:0] counter;
    always @(posedge CLK or negedge RSTn) begin
        if(!RSTn) begin
            ledG <= 1'b0;
            ledR <= 1'b0;
            ledIR <= 1'b0;
            counter <= 24'b0;
        end else begin
            if (counter == 24'd3125000) begin
                counter <= 24'b0;
                if(ledG == 1'b1) begin
                    ledR <= 1'b1;
                    ledG <= 1'b0;
                end
                else if(ledR == 1'b1) begin
                    ledIR <= 1'b1;
                    ledR <= 1'b0;
                end
                else if(ledIR == 1'b1) begin
                    ledIR <= 1'b0;
                end else begin
                    ledG <= 1'b1;
                end
            end else begin
                counter <= counter + 24'b1;
            end
        end
    end
    assign w_ledG = ledG;
    assign w_ledR = ledR;
    assign w_ledIR = ledIR;
endmodule