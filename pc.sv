`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:30:09 PM
// Design Name: 
// Module Name: pc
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


module pc(
input logic clk,rst,StallF,
input logic [31:0] PCnext,
output logic [31:0] PCF
    );
    
    
    always_ff@(posedge clk or posedge rst)
    begin
    if(rst)
    PCF <= 32'h0;
     else if (!StallF)
    PCF <= PCnext;
    end
    
endmodule
