`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:02:01 PM
// Design Name: 
// Module Name: IE_stage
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


module IE_stage(
input logic clk,rst,RegWriteE,
input logic [1:0] ResultSrcE,
input logic MemWriteE,
input logic JumpE,
input logic BranchE,
input logic [3:0] ALUControlE,
input logic ALUSrcE,
input logic [31:0] RD1E,RD2E,PCE,
input logic [4:0] RdE,
input logic [31:0] ImmExtE,PCPlus4E,
input logic [4:0] RS1E,RS2E,
input logic [1:0] ForwardAE,ForwardBE,
input logic [31:0] ResultW,
input logic [31:0] ALUResultM_SC,  // from MEM stage
input logic FlushE,
input logic [2:0] LoadTypeE,
input logic [1:0] StoreTypeE,//new for store
input logic [2:0] BranchTypeE, //new input for branch
input logic JalrE,LuiE,AuipcE,
output logic PCSrcE,RegWriteM,
output logic [1:0] ResultSrcM,
output logic MemWriteM,
output logic [31:0] ALUResultM,WriteDataM,PCPlus4M,PCTargetE,
output logic [4:0] RdM,
output logic [2:0] LoadTypeM,
output logic [1:0] StoreTypeM, //new for store
output logic [31:0] JumpTargetE
    );
    
    logic PCSrcE_r;
    logic [31:0] SrcBE,ALUResultE;
    logic [31:0] SrcAE;
    logic [31:0] ForwardedB,ExecResultE;
    logic BranchTaken;
    
    
    and_or_execute aoe(
.BranchTakenE(BranchTaken),
.BranchE(BranchE),
.JumpE(JumpE),
.JalrE(JalrE),
.PCSrcE(PCSrcE_r)
    );
    
    ALU a1(
.SrcAE(SrcAE),
.SrcBE(SrcBE),
.ALUControlE(ALUControlE),
.ALUOut(ALUResultE)
//.Zero(ZeroE)
    );
    
    mux_ex me(
.SrcBE_mux(ForwardedB),
.ImmExtE_r(ImmExtE),
.ALUSrcE(ALUSrcE),
.SrcBE(SrcBE)
    );
    
    Adder_ex ae(
.PCE(PCE),
.ImmExtE(ImmExtE),
.PCTargetE(PCTargetE)
    );
    
    MUX1_hazard mux(
.RD1E(RD1E),
.ResultW(ResultW),
.ALUResultM(ALUResultM_SC),
.ForwardAE(ForwardAE),
.SrcAE(SrcAE)
    );
    
    MUX2_Hazard mux2(
.RD2E(RD2E),
.ResultW(ResultW),
.ALUResultM(ALUResultM_SC),
.ForwardBE(ForwardBE),
.SrcBE_mux(ForwardedB)
    );
    
    branch_comp bc(
.A(SrcAE),
.B(ForwardedB),
.BranchTypeE(BranchTypeE),
.BranchTaken(BranchTaken)
    );
    
    Jalr_box jb(
.JalrE(JalrE),
.PCTargetE(PCTargetE),
.ALUResultE(ALUResultE),
.JumpTargetE(JumpTargetE)
    );
    
    //for u type instruction
    always_comb begin
    if (LuiE)
        ExecResultE = ImmExtE;
    else if (AuipcE)
        ExecResultE = PCE + ImmExtE;
    else
        ExecResultE = ALUResultE;
    end

    always_ff@(posedge clk or posedge rst)
    begin
    if(rst) begin
    ALUResultM <= 0;
    RegWriteM <= 0;
    MemWriteM <= 0;
    ResultSrcM <= 0;
    WriteDataM <= 0;
    RdM <= 0; 
    PCPlus4M <= 0;
    LoadTypeM <= 0;
    StoreTypeM <= 0;
//    PCSrcE <= 0;
    end
        else if(FlushE) begin
    ALUResultM <= 0;
    RegWriteM <= 0;
    MemWriteM <= 0;
    ResultSrcM <= 0;
    WriteDataM <= 0;
    RdM <= 0;
    PCPlus4M <= 0;
    LoadTypeM <= 0;
    StoreTypeM <= 0;
//    PCSrcE <= 0;
    end
    else begin
    ALUResultM <= ExecResultE;
    RegWriteM <= RegWriteE;
    MemWriteM <= MemWriteE;
    ResultSrcM <= ResultSrcE;
    WriteDataM <= ForwardedB;
    RdM <= RdE;
    PCPlus4M <= PCPlus4E;
    LoadTypeM <= LoadTypeE;
    StoreTypeM <= StoreTypeE;
    end
    end
   assign PCSrcE = PCSrcE_r;
always @(posedge clk) begin
    if (!rst) begin
        $display("PC=%h | A=%d B=%d | ALUResult=%d", PCE, SrcAE, SrcBE, ALUResultE);
    end
end

endmodule
