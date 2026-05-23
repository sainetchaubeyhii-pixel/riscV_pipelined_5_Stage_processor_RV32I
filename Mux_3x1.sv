`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/21/2026 12:18:15 AM
// Design Name: 
// Module Name: Mux_3x1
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


module Mux_3x1(
input logic [31:0] ALUResultM_2,
input logic [31:0] ReadDataW,
input logic [31:0] PCPlus4W,
input logic [1:0] ResultSrcW,
output logic [31:0] ResultW
    );
    
    always_comb begin
    case (ResultSrcW)
        2'b00: ResultW = ALUResultM_2;
        2'b01: ResultW = ReadDataW;
        2'b10: ResultW = PCPlus4W;
        default: ResultW = 32'b0; 
    endcase
end
     
endmodule
