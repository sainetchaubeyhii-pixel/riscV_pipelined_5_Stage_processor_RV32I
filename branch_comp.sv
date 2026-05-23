`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/03/2026 04:01:12 PM
// Design Name: 
// Module Name: branch_comp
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


module branch_comp(
input logic [31:0] A,B,
input logic [2:0] BranchTypeE,
output logic    BranchTaken
    );
    
    always_comb begin
    case(BranchTypeE)
    
    3'b000 : BranchTaken = (A == B); //beq
    3'b001 : BranchTaken = (A != B); //bne
    3'b010 : BranchTaken = ($signed(A) < $signed(B)); //blt
    3'b011 : BranchTaken = ($signed(A) >= $signed(B)); //bge
    3'b100 : BranchTaken = (A < B); //bltu
    3'b101 : BranchTaken = (A >= B); //bgeu
    default : BranchTaken = 1'b0;
    endcase
    end
    
endmodule
