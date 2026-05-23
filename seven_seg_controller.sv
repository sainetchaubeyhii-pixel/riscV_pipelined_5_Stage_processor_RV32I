`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/21/2026 11:49:13 PM
// Design Name: 
// Module Name: seven_seg_controller
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module seven_seg_controller(
    input logic clk, rst,
    input logic [15:0] data,
    output logic [6:0] seg,
    output logic [3:0] an
);

    logic [1:0] digit_sel;
    logic [3:0] digit;
    logic [19:0] refresh_counter;

    // refresh counter
    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            refresh_counter <= 0;
        else
            refresh_counter <= refresh_counter + 1;
    end

    assign digit_sel = refresh_counter[19:18];

    always_comb begin
        case(digit_sel)
            2'b00: begin an = 4'b1110; digit = data[3:0]; end
            2'b01: begin an = 4'b1101; digit = data[7:4]; end
            2'b10: begin an = 4'b1011; digit = data[11:8]; end
            2'b11: begin an = 4'b0111; digit = data[15:12]; end
        endcase
    end

    seven_seg_decoder dec (
        .digit(digit),
        .seg(seg)
    );

endmodule
