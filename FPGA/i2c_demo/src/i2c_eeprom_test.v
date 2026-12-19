//*************************************************************************\
//Copyright (c) 2017,ALINX(shanghai) Technology Co.,Ltd,All rights reserved
//
//                   File Name  :  i2c_eeprom_test.v
//                Project Name  :  
//                      Author  : lhj 
//                       Email  :  
//                     Company  :  ALINX(shanghai) Technology Co.,Ltd
//                         WEB  :  http://www.alinx.cn/
//==========================================================================
//   Description:   
//
//   
//==========================================================================
//  Revision History:
//  Date          By            Revision    Change Description
//--------------------------------------------------------------------------
//  2018/01/04    lhj         1.0         Original
//*************************************************************************/
module i2c_eeprom_test
(
    input CLK,
    input RSTn,
    input key1, // +1
    input key2, // -1
    input key3, // =0
    output [7:0] digitaltube_out,
    output reg [5:0] digitaltube_enablement,
    inout i2c_sda,
    inout i2c_scl
);
/*************************************************************************
Defines the states of operating the EEPROM state machine
****************************************************************************/
localparam STATE_INIT = 0;
localparam STATE_READ = 1;
localparam STATE_WAIT0 = 2;
localparam STATE_INCREASE = 3;
localparam STATE_DECREASE = 4;
localparam STATE_RESET = 5;
localparam STATE_WRITE = 6;

reg[3:0] state;

reg[7:0] read_data;
reg[31:0] timer;

wire scl_pad_i;
wire scl_pad_o;
wire scl_padoen_o;

wire sda_pad_i;
wire sda_pad_o;
wire sda_padoen_o;

reg[ 7:0] i2c_slave_dev_addr;   // i2c device address
reg[15:0] i2c_slave_reg_addr;   // i2c register address
reg[ 7:0] i2c_write_data;       // i2c write data
reg i2c_read_req;               // i2c reading request
wire i2c_read_req_ack;          // i2c reading request response
reg i2c_write_req;              //i2c writing request
wire i2c_write_req_ack;         // i2c writing request response
wire[7:0] i2c_read_data;        // i2c read data

/*************************************************************************
Only one pulse is generated when a key is pressed to meet requirements.
****************************************************************************/
wire key1_debounce_out;
button_debounce u_button_debounce_key1 (
    .CLK (CLK),
    .RSTn (RSTn),
    .button_in (key1),
    .button_out (key1_debounce_out)
);

wire key2_debounce_out;
button_debounce u_button_debounce_key2 (
    .CLK (CLK),
    .RSTn (RSTn),
    .button_in (key2),
    .button_out (key2_debounce_out)
);

wire key3_debounce_out;
button_debounce u_button_debounce_key3 (
    .CLK (CLK),
    .RSTn (RSTn),
    .button_in (key3),
    .button_out (key3_debounce_out)
);

reg [3:0] numbers [5:0];

/*************************************************************************
This module is a state machine that generates reading and writing EEPROM
****************************************************************************/ 
always @(posedge CLK or negedge RSTn) begin
    if(RSTn == 1'b0) begin
        state <= STATE_INIT;
        i2c_write_req <= 1'b0;
        read_data <= 8'h00;
        timer <= 32'd0;
        i2c_write_data <= 8'd0;
        i2c_slave_reg_addr <= 16'd0;
        i2c_slave_dev_addr <= 8'ha0;//1010 0000
        i2c_read_req <= 1'b0;
    end else case(state)
            STATE_INIT:
            begin
                if(timer >= 32'd15000000) begin //300ms
                    timer <= 32'b0;
                    state <= STATE_READ;
                end else begin
                    timer <= timer + 32'd1;
                    numbers[0] <= 4'b0;
                    numbers[1] <= 4'b0;
                    numbers[2] <= 4'b0;
                    numbers[3] <= 4'b0;
                    numbers[4] <= 4'b0;
                    numbers[5] <= 4'b0;
                end
            end
            STATE_READ:
            begin
                if(i2c_read_req_ack)//i2c reading request response
                begin
                    i2c_read_req <= 1'b0;
                    read_data <= i2c_read_data;
                    numbers[5] <= i2c_read_data / 100;
                    numbers[4] <= (i2c_read_data / 10) % 10;
                    numbers[3] <= i2c_read_data % 10;
                    state <= STATE_WAIT0;
                end
                else
                begin
                    i2c_read_req <= 1'b1; //generate  reading request
                    i2c_slave_dev_addr <= 8'ha0;
                    i2c_slave_reg_addr <= 16'd0;
                end
            end
            STATE_WAIT0:
            begin
                if(!key1_debounce_out) begin
                    state <= STATE_INCREASE;
                end else if(!key2_debounce_out) begin
                    state <= STATE_DECREASE;
                end else if(!key3_debounce_out) begin
                    state <= STATE_RESET;
                end
            end
            STATE_INCREASE:
            begin
                read_data <= read_data + 8'b1;
                state <= STATE_WRITE;
            end
            STATE_DECREASE:
            begin
                read_data <= read_data - 8'b1;
                state <= STATE_WRITE;
            end
            STATE_RESET:
            begin
                read_data <= 8'b0;
                state <= STATE_WRITE;
            end
            STATE_WRITE:
            begin
                if(i2c_write_req_ack)//i2c writing request response
                begin
                    i2c_write_req <= 1'b0;
                    state <= STATE_INIT;
                end else begin
                    i2c_write_req <= 1'b1; //generate  writing request
                    i2c_write_data <= read_data;
                end
            end
            default:
                state <= STATE_INIT;
        endcase
end

assign sda_pad_i = i2c_sda;
assign i2c_sda = ~sda_padoen_o ? sda_pad_o : 1'bz;
assign scl_pad_i = i2c_scl;
assign i2c_scl = ~scl_padoen_o ? scl_pad_o : 1'bz;
/*************************************************************************
Operate I2C bus to write or read I2C device data
****************************************************************************/ 
i2c_master_top i2c_master_top_m0
(
.rst(~RSTn),
.clk(CLK),
.clk_div_cnt(16'd99),       //Standard mode:100Khz

// I2C signals 
// i2c clock line
.scl_pad_i(scl_pad_i),            // SCL-line input
.scl_pad_o(scl_pad_o),            // SCL-line output (always 1'b0)
.scl_padoen_o(scl_padoen_o),      // SCL-line output enable (active low)

// i2c data line
.sda_pad_i(sda_pad_i),           // SDA-line input
.sda_pad_o(sda_pad_o),           // SDA-line output (always 1'b0)
.sda_padoen_o(sda_padoen_o),     // SDA-line output enable (active low)

.i2c_addr_2byte(1'b0),
.i2c_read_req(i2c_read_req),
.i2c_read_req_ack(i2c_read_req_ack),
.i2c_write_req(i2c_write_req),
.i2c_write_req_ack(i2c_write_req_ack),
.i2c_slave_dev_addr(i2c_slave_dev_addr),
.i2c_slave_reg_addr(i2c_slave_reg_addr),
.i2c_write_data(i2c_write_data),
.i2c_read_data(i2c_read_data),
.error()
);

/*********************************
  This update the digital tube
*********************************/
wire digitaltube_clk;
dig_clock_generator u_digitaltube_clk_generator(
    .CLK (CLK),
    .RSTn (RSTn),
    .dig_clk (digitaltube_clk)
);

reg [3:0] number_to_show;
digitaltube_convert (
    .number (number_to_show),
    .control_out (digitaltube_out)
);

reg [3:0] current_digit;
always @(posedge digitaltube_clk or negedge RSTn) begin
    if(!RSTn) begin
        current_digit <= 4'b0;
        number_to_show <= 4'b0;
        digitaltube_enablement[0] <= 1'b1;
        digitaltube_enablement[1] <= 1'b1;
        digitaltube_enablement[2] <= 1'b1;
        digitaltube_enablement[3] <= 1'b1;
        digitaltube_enablement[4] <= 1'b1;
        digitaltube_enablement[5] <= 1'b1;
    end else begin
        if(current_digit == 4'd5) begin
            current_digit <= 4'b0;
        end else begin
            current_digit <= current_digit + 4'b1;
        end

        number_to_show <= numbers[current_digit];
        digitaltube_enablement[0] <= ((current_digit == 4'd0) ? 1'b0 : 1'b1);
        digitaltube_enablement[1] <= ((current_digit == 4'd1) ? 1'b0 : 1'b1);
        digitaltube_enablement[2] <= ((current_digit == 4'd2) ? 1'b0 : 1'b1);
        digitaltube_enablement[3] <= ((current_digit == 4'd3) ? 1'b0 : 1'b1);
        digitaltube_enablement[4] <= ((current_digit == 4'd4) ? 1'b0 : 1'b1);
        digitaltube_enablement[5] <= ((current_digit == 4'd5) ? 1'b0 : 1'b1);
    end
end

endmodule 