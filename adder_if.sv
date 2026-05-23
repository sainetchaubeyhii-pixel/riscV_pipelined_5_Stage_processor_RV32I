`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:33:20 PM
// Design Name: 
// Module Name: adder_if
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


module adder_if(
input logic [31:0] PC,
output logic [31:0] PCPlus4
    );
    
    assign PCPlus4 = PC + 32'h00000004;
    
endmodule
