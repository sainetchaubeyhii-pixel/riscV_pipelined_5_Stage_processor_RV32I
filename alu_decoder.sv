`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 05:41:38 PM
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(
input logic opb5,
input logic [2:0] funct3,
input logic  funct7b5,
input logic [1:0] ALUOp,
output logic [3:0] ALUControl
);

logic  RtypeSub;

assign RtypeSub = funct7b5 & opb5;  // TRUE for R-type subtract

always_comb begin
case(ALUOp)
2'b00: ALUControl = 4'b0000; // addition
2'b01: ALUControl = 4'b0001; // subtraction
default: case(funct3) // R-type or I-type ALU

3'b000: if (RtypeSub)
ALUControl = 4'b0001; // sub
else
ALUControl = 4'b0000; // add, addi

3'b010: ALUControl = 4'b0101; // slt, slti
3'b110: ALUControl = 4'b0011; // or, ori
3'b111: ALUControl = 4'b0010; // and, andi
3'b100: ALUControl = 4'b0100; // XOR & xori
3'b001: ALUControl = 4'b0110; // SLL & slli
3'b011: ALUControl = 4'b1001; // SLTU & sltiu
//now i am adding SRL FOR AVERAGING
3'b101 : begin
if (funct7b5 == 1'b0)
 ALUControl = 4'b0111; //SRL /SRLI
else
 ALUControl = 4'b0110; //sra/srai
 end
 
default: ALUControl = 4'b0000; 
endcase
         endcase
         end
         endmodule