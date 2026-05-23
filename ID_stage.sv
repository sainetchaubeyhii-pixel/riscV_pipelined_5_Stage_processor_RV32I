`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 06:14:43 PM
// Design Name: 
// Module Name: ID_stage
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


module ID_stage(
input logic clk,rst,
input logic [31:0] InstrD,
input logic [31:0] PCD,
input logic [31:0] PCPlus4D,
input logic [4:0] RdW,
input logic [31:0] ResultW,
input logic RegWriteW,
input logic FlushE,
output logic RegWriteE,
output logic [1:0] ResultSrcE,
output logic MemWriteE,JumpE,BranchE,
output logic [3:0] ALUControlE,
output logic ALUSrcE,
output logic [31:0] RD1E,RD2E,PCE,
output logic [4:0] RdE,
output logic [31:0] ImmExtE,
output logic [31:0] PCPlus4E,
output logic [4:0] RS1E,
output logic [4:0] RS2E,
output logic [4:0] RS1D, RS2D,
output logic [2:0] LoadTypeE,
output logic [1:0] StoreTypeE, //new for store
output logic [2:0] BranchTypeE, // new output for branch
output logic JalrE,LuiE,AuipcE
    );
    
    logic [1:0] ResultSrcD;
    logic [2:0] ImmSrcD;
    logic MemWriteD,ALUSrcD,RegWriteD,JumpD,BranchD;
    logic [3:0] ALUControlD;
    logic [31:0] RD1_D,RD2_D,ImmExtD;
    logic [4:0] RdD;
    logic [2:0] LoadTypeE_r;
    logic [1:0] StoreTypeD;
    logic [2:0] BranchTypeD;
    logic JalrD,LuiD,AuipcD;
    
    control_unit cu(
.op(InstrD[6:0]),
.funct3(InstrD[14:12]),
.funct7b5(InstrD[30]),
.ResultSrc(ResultSrcD),
.MemWrite(MemWriteD),
.ALUSrc(ALUSrcD),
.RegWrite(RegWriteD),
.Jump(JumpD),
.ImmSrc(ImmSrcD),
.Branch(BranchD),
.ALUControl(ALUControlD),
.LoadTypeE(LoadTypeE_r),
.StoreType(StoreTypeD),
.BranchType(BranchTypeD),
.Jalr(JalrD),
.Lui(LuiD),
.Auipc(AuipcD)
);


register_file rf(
.clk(clk),
.A1(InstrD[19:15]),
.A2(InstrD[24:20]),
.A3(RdW),
.WE3(RegWriteW),//write enable port
.WD3(ResultW), //write_data
.RD1(RD1_D),
.RD2(RD2_D)
    );
    
    
extend rs(
.InstrD(InstrD[31:7]),
.ImmSrcD(ImmSrcD),
.ImmExtD(ImmExtD)
);

always_ff@(posedge clk or posedge rst) begin
if(rst) begin
ResultSrcE <= 0;
MemWriteE <= 0;
ALUSrcE <= 0;
RegWriteE <= 0;
JumpE <= 0;
BranchE <= 0;
ALUControlE <= 0;
RD1E <= 0;
RD2E <= 0;
ImmExtE <= 0;
PCE <= 0;
RdE <= 0;
PCPlus4E <= 0;
RS1E <= 5'd0;
RS2E <= 5'd0; 
LoadTypeE <= 0;
StoreTypeE <= 0;
BranchTypeE <= 0;
JalrE <= 0;
LuiE <= 0;
AuipcE <= 0;
end 
else if(FlushE)
 begin
ResultSrcE <= 0;
MemWriteE <= 0;
ALUSrcE <= 0;
RegWriteE <= 0;
JumpE <= 0;
BranchE <= 0;
ALUControlE <= 0;
RD1E <= 0;
RD2E <= 0;
ImmExtE <= 0;
PCE <= 0;
RdE <= 0;
PCPlus4E <= 0;
RS1E <= 0;
RS2E <= 0;
LoadTypeE <= 0;
StoreTypeE <= 0; 
BranchTypeE <= 0;
JalrE <= 0;
LuiE <= 0;
AuipcE <= 0;
end

else begin
ResultSrcE <= ResultSrcD;
MemWriteE <= MemWriteD;
ALUSrcE <= ALUSrcD;
RegWriteE <= RegWriteD;
JumpE <= JumpD;
BranchE <= BranchD;
ALUControlE <= ALUControlD;
RD1E <= RD1_D;
RD2E <= RD2_D;
ImmExtE <= ImmExtD;
PCE <= PCD;
RdE <= RdD;
PCPlus4E <= PCPlus4D;
RS1E <= RS1D;
RS2E <= RS2D;
LoadTypeE <= LoadTypeE_r;
StoreTypeE <= StoreTypeD;
BranchTypeE <= BranchTypeD;
JalrE <= JalrD;
LuiE <= LuiD;
AuipcE <= AuipcD;
end
end

assign RS1D = InstrD[19:15];
assign RS2D = InstrD[24:20];
assign RdD = InstrD[11:7];

endmodule