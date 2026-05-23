`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:11:28 PM
// Design Name: 
// Module Name: Adder_ex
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


module Adder_ex(
input logic [31:0] PCE,
input logic [31:0] ImmExtE,
output logic [31:0] PCTargetE
    );
    
    assign PCTargetE = PCE + ImmExtE;//output galat aa raha issi liye  left shift kiya
    
endmodule
