`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/21/2026 12:24:23 AM
// Design Name: 
// Module Name: Writeback_stage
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


module Writeback_stage(
input logic clk,rst,
input logic RegWriteW,
input logic [1:0] ResultSrcW,
input logic [31:0] ALUResultM_2,ReadDataW,PCPlus4W,
input logic [4:0] RdW,
output logic [31:0] ResultW,
output logic [4:0] RdW_output,
output logic RegWriteW_output
    );
    
    Mux_3x1 m31(
.ALUResultM_2(ALUResultM_2),
.ReadDataW(ReadDataW),
.PCPlus4W(PCPlus4W),
.ResultSrcW(ResultSrcW),
.ResultW(ResultW)
    );
    
//always_ff @(posedge clk or posedge rst) begin
//    if (rst) begin
//        RdW_output <= 0;
//        RegWriteW_output <= 0;
//    end else begin
//        RdW_output <= RdW;
//        RegWriteW_output <= RegWriteW;
//    end
//end
    
    assign RdW_output = RdW;
    assign RegWriteW_output = RegWriteW;
    
    always @(posedge clk) begin
    if (RegWriteW) begin
        $display("WB: Rd=%0d Result=%0d Src=%b", RdW, ResultW, ResultSrcW);
    end
end
endmodule
