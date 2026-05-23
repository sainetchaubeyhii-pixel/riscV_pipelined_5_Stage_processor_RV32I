`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/26/2026 07:23:55 PM
// Design Name: 
// Module Name: counter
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


module counter(
input logic clk,rst,
input logic en,
input logic [2:0] n, // 3-bit input to choose n at runtime
output logic [5:0] counter,
output logic done
    );

    
    always_ff@(posedge clk or posedge rst)
    begin
    if(rst) begin
    counter <= 6'd0;
    done <= 0;
    end
    else begin
    done <= 0;
    if(en) begin
    counter <= counter + 1'b1;
    end   
    else if(counter + 1'b1 ==  (1 << n)) begin
                    done <= 1'b1; // trigger done when 2^n no. 
                    counter <= 6'd0; // when counter rst after averaging
            end
            end
            end
    
endmodule
