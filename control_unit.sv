`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:34:50 PM
// Design Name: 
// Module Name: IF_top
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

module control_unit(
input logic [6:0] op,
input logic [2:0] funct3,
input logic funct7b5,
output logic [1:0] ResultSrc,
output logic MemWrite,
output logic ALUSrc,
output logic RegWrite, Jump,
output logic [2:0] ImmSrc,
output  logic Branch,
output logic [3:0] ALUControl,
output logic [2:0] LoadTypeE,
output logic [1:0] StoreType,
output logic [2:0] BranchType,
output logic Jalr,Lui,Auipc
);
 logic [1:0] ALUOp;
 
 main_decoder md(
 .op(op),
 .funct3(funct3),
 .ResultSrc(ResultSrc),
 .MemWrite(MemWrite),
 .Branch(Branch),
 .ALUSrc(ALUSrc),
 .RegWrite(RegWrite),
 .Jump(Jump),
 .ImmSrc(ImmSrc),
 .ALUOp(ALUOp),
 .LoadTypeE(LoadTypeE),
 .StoreType(StoreType),
 .BranchType(BranchType),
 .Jalr(Jalr),
 .Lui(Lui),
 .Auipc(Auipc)
 );
//ALUOP main decoder ka output  aur aludecoder ka input
 alu_decoder ad(
 .opb5(op[5]),
 .funct3(funct3),
 .funct7b5(funct7b5),
 .ALUOp(ALUOp),
 .ALUControl(ALUControl)
 );

 
endmodule