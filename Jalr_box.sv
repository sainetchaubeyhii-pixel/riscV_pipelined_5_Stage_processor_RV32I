`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2026 04:41:14 PM
// Design Name: 
// Module Name: Jalr_box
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


module Jalr_box(
input logic JalrE,
input logic [31:0] PCTargetE,ALUResultE,
output logic [31:0] JumpTargetE
    );
    
    assign JumpTargetE = JalrE ? {ALUResultE[31:1],1'b0} : PCTargetE;
    
endmodule
