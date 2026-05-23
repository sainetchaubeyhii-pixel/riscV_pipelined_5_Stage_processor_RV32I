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


module IF_top(
input logic clk,rst,
input logic PCSrcE, 
input logic [31:0] PCTargetE,
input logic FlushD,
input logic StallF,StallD,
output logic [31:0] InstrD,
output logic [31:0] PCD,
output logic [31:0] PCPlus4D
    );
    
    logic [31:0] PCPlus4F,PCnext,PCF,InstrF;
    
    mux m1(
    .a(PCPlus4F),
    .b(PCTargetE),
    .PCSrcE(PCSrcE),
    .c(PCnext)
    );
    

    pc pc1(
    .clk(clk),
    .rst(rst),
    .StallF(StallF),
    .PCnext(PCnext),
    .PCF(PCF)
    );

    //pc + 4
    assign PCPlus4F = PCF + 4;
    
    //IM
    instruction_memory im(
    .A(PCF),
    .RD(InstrF)
    );
    
    always_ff@(posedge clk or posedge rst) begin
    if (rst) begin
        InstrD <= 32'h00000013; //NOP instruction
        PCPlus4D <= 32'h0;
        PCD <= 32'h0;
    end
else if (FlushD) begin
    InstrD <= 32'h00000013; // NOP
    PCPlus4D <= 32'h0;
    PCD <= 32'h0;
end
else if(StallD) begin
    InstrD <= InstrD;
    PCPlus4D <= PCPlus4D;
    PCD <= PCD;
end
else begin
    InstrD <= InstrF;
    PCPlus4D <= PCPlus4F;
    PCD <= PCF;
    end
end

endmodule
