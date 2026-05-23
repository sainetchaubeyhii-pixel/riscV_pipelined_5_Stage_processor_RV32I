`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:03:31 PM
// Design Name: 
// Module Name: ALU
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


module ALU #(parameter WIDTH = 32)(
input logic [WIDTH - 1:0] SrcAE,SrcBE,
input logic [3:0] ALUControlE,
output logic [WIDTH - 1:0] ALUOut
//output logic Zero
    );
    
 
 always_comb 
 begin
 case(ALUControlE)
 4'b0000 : ALUOut = SrcAE + SrcBE ; //Add & ADDI 
 4'b0001 : ALUOut = SrcAE - SrcBE ; //Sub
 4'b0010 : ALUOut = SrcAE & SrcBE ; //and & andi
 4'b0011 : ALUOut = SrcAE | SrcBE ; //or & ori
 4'b0100: ALUOut = SrcAE ^ SrcBE;  // XOR / XORI 
 4'b0101 : ALUOut = {{WIDTH-1{1'b0}},($signed(SrcAE) < $signed(SrcBE))}; //slt & slti
 4'b0110: ALUOut = SrcAE << SrcBE[4:0]; // SLL & slli //
 4'b0111: ALUOut = SrcAE >> SrcBE[4:0]; // SRL & SRLI
 4'b0110: ALUOut = $signed(SrcAE) >>> (SrcBE[4:0]); //SRA & srai
 4'b1001 : ALUOut = (SrcAE < SrcBE) ? 32'h1 : 32'h0 ; //sltu & sltui
 default : ALUOut = 32'h0;  
 endcase
 end
 
// assign Zero = (ALUOut == 0) ? 1'b1 : 1'b0;
 initial begin
 $display("ALUControlE = %b", ALUControlE);
 end
endmodule
