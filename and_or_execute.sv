`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:13:56 PM
// Design Name: 
// Module Name: and_or_execute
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


module and_or_execute(
input logic BranchTakenE,
input logic BranchE,
input logic JumpE,
input logic JalrE, //new input 
output logic PCSrcE
    );
    
    assign PCSrcE = (BranchE & BranchTakenE) | JumpE | JalrE;
    
endmodule
