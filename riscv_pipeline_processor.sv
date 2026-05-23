`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:25:54 PM
// Design Name: 
// Module Name: riscv_pipeline_processor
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

module riscv_pipeline_processor(
input logic clk,rst
    );
    
    logic PCSrcE,RegWriteW_r,RegWriteE,MemWriteE,JumpE,BranchE,ALUSrcE,RegWriteM;
    logic MemWriteM,RegWriteW;
    logic [31:0] PCTargetE,PCD,PCPlus4D,InstrD,ResultW,RD1E,RD2E,PCE,ImmExtE,PCPlus4E;
    logic [31:0] ALUResultM,WriteDataM,PCPlus4M,ALUResultM_2,ReadDataW,PCPlus4W;
    logic [4:0] RdW,RDE,RdM,RdW_r,RS1E,RS2E;
    logic [1:0] ResultSrcE,ResultSrcM,ResultSrcW,ForwardAE,ForwardBE;
    logic [3:0] ALUControlE;
    logic [31:0] ALUResultM_SC;
    logic [31:0] ALUResultM_forward;
    logic FlushD, FlushE;
    logic [4:0] RS1D, RS2D;
    logic StallD, StallF;
    logic FlushE_hazard,PCSrcE_h;
    logic [2:0] LoadTypeE,LoadTypeM;
    logic [1:0] StoreTypeE,StoreTypeM;
    logic [2:0] BranchTypeE;
    logic JalrE,FlushD_hazard;
    logic [31:0] JumpTargetE;
    logic LuiE,AuipcE;
    
    IF_top ift(
.clk(clk),
.rst(rst),
.PCSrcE(PCSrcE), 
.PCTargetE(JumpTargetE),//PCTargetE
.FlushD(FlushD),
.StallF(StallF),
.StallD(StallD),
.InstrD(InstrD),
.PCD(PCD),
.PCPlus4D(PCPlus4D)
    );
    
    ID_stage ids(
.clk(clk),
.rst(rst),
.InstrD(InstrD),
.PCD(PCD),
.PCPlus4D(PCPlus4D),
.RdW(RdW),
.ResultW(ResultW),
.RegWriteW(RegWriteW_r),
.FlushE(FlushE),
.RegWriteE(RegWriteE),
.ResultSrcE(ResultSrcE),
.MemWriteE(MemWriteE),
.JumpE(JumpE),
.BranchE(BranchE),
.ALUControlE(ALUControlE),
.ALUSrcE(ALUSrcE),
.RD1E(RD1E),
.RD2E(RD2E),
.PCE(PCE),
.RdE(RDE),
.ImmExtE(ImmExtE),
.PCPlus4E(PCPlus4E),
.RS1E(RS1E),
.RS2E(RS2E),
.RS1D(RS1D),
.RS2D(RS2D),
.LoadTypeE(LoadTypeE),
.StoreTypeE(StoreTypeE),
.BranchTypeE(BranchTypeE),
.JalrE(JalrE),
.LuiE(LuiE),
.AuipcE(AuipcE)
    );
    
    IE_stage ies(
.clk(clk),
.rst(rst),
.RegWriteE(RegWriteE),
.ResultSrcE(ResultSrcE),
.MemWriteE(MemWriteE),
.JumpE(JumpE),
.BranchE(BranchE),
.ALUControlE(ALUControlE),
.ALUSrcE(ALUSrcE),
.RD1E(RD1E),
.RD2E(RD2E),
.PCE(PCE),
.RdE(RDE),
.ImmExtE(ImmExtE),
.PCPlus4E(PCPlus4E),
.RS1E(RS1E),
.RS2E(RS2E),
.ForwardAE(ForwardAE),
.ForwardBE(ForwardBE),
.ResultW(ResultW),
.ALUResultM_SC(ALUResultM_forward),
.FlushE(FlushE),
.LoadTypeE(LoadTypeE),
.StoreTypeE(StoreTypeE),
.BranchTypeE(BranchTypeE),
.JalrE(JalrE),
.LuiE(LuiE),
.AuipcE(AuipcE),
.PCSrcE(PCSrcE),
.RegWriteM(RegWriteM),
.ResultSrcM(ResultSrcM),
.MemWriteM(MemWriteM),
.ALUResultM(ALUResultM),
.WriteDataM(WriteDataM),
.PCPlus4M(PCPlus4M),
.PCTargetE(PCTargetE),
.RdM(RdM),
.LoadTypeM(LoadTypeM),
.StoreTypeM(StoreTypeM),
.JumpTargetE(JumpTargetE)
    );
    
    Memory_stage ms(
.clk(clk),
.rst(rst),
.RegWriteM(RegWriteM),
.ResultSrcM(ResultSrcM),
.MemWriteM(MemWriteM),
.ALUResultM(ALUResultM),
.WriteDataM(WriteDataM),
.RdM(RdM),
.PCPlus4M(PCPlus4M),
.LoadTypeM(LoadTypeM),
.StoreTypeM(StoreTypeM),
.RegWriteW(RegWriteW),
.ResultSrcW(ResultSrcW),
.ALUResultM_2(ALUResultM_2),
.ReadDataW(ReadDataW),
.PCPlus4W(PCPlus4W),
.RdW(RdW_r)
    );
    
    Writeback_stage wbs(
    .clk(clk),
    .rst(rst),
.RegWriteW(RegWriteW),
.ResultSrcW(ResultSrcW),
.ALUResultM_2(ALUResultM_2),
.ReadDataW(ReadDataW),
.PCPlus4W(PCPlus4W),
.RdW(RdW_r),
.ResultW(ResultW),
.RdW_output(RdW),
.RegWriteW_output(RegWriteW_r)
    );
    
    Hazard_Unit hu(
    .RS1E(RS1E),
    .RS2E(RS2E),
    .RegWriteM(RegWriteM),
    .RdM(RdM),
    .RegWriteW(RegWriteW),
    .RdW(RdW),
    .ResultSrcE0(ResultSrcE[0]),
    .RdE(RDE),
    .RS1D(RS1D),
    .RS2D(RS2D),
    .PCSrcE(PCSrcE_h),
    .ForwardAE(ForwardAE),
    .ForwardBE(ForwardBE),
    .FlushE(FlushE_hazard),
    .StallD(StallD),
    .StallF(StallF),
    .FlushD(FlushD_hazard)
    );
    
    assign FlushD = PCSrcE | FlushD_hazard;
    assign FlushE = PCSrcE | FlushE_hazard;
    assign PCSrcE_h = PCSrcE;
    
    assign ALUResultM_forward = ALUResultM;
endmodule

