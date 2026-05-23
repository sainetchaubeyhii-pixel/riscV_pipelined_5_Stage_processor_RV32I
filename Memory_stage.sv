`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:54:10 PM
// Design Name: 
// Module Name: Memory_stage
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


module Memory_stage(
input logic clk,rst,
input logic RegWriteM,
input logic [1:0] ResultSrcM,
input logic MemWriteM,
input logic [31:0] ALUResultM,WriteDataM,
input logic [4:0] RdM,
input logic [31:0] PCPlus4M,
input logic [2:0] LoadTypeM,//new
input logic [1:0] StoreTypeM,// new for store
output logic RegWriteW,
output logic [1:0] ResultSrcW,
output logic [31:0] ALUResultM_2,ReadDataW,PCPlus4W,
output logic [4:0] RdW
    );
    
    logic [31:0] RD_mem,LoadDataM;
    logic [31:0] WriteData_store;
    logic [3:0] ByteEn;
    
    data_memory dm( //ADDR AND DATA WIDTH
.clk(clk),
.A(ALUResultM),
.WD(WriteData_store),
.WE(MemWriteM),
.ByteEn(ByteEn),
.RD(RD_mem)
    );
    
    loadextend le(
    .ReadDataM(RD_mem),
    .AddrLow(ALUResultM[1:0]),
    .LoadTypeM(LoadTypeM),
    .LoadDataM(LoadDataM)
);

store_extension se(
.StoreTypeM(StoreTypeM),
.Addr_low(ALUResultM[1:0]),
.WriteData(WriteDataM),
.WriteDataOut(WriteData_store),
.ByteEn(ByteEn)
    );
    
    always_ff@(posedge clk or posedge rst)
    begin
    if(rst) begin
    ReadDataW <= 0;
    ALUResultM_2 <= 0;
    RegWriteW <= 0;
    ResultSrcW <= 0;
    RdW <= 0;
    PCPlus4W <= 0;
    end
    else begin
    ReadDataW <= LoadDataM;
    ALUResultM_2 <= ALUResultM;
    RegWriteW <= RegWriteM;
    ResultSrcW <= ResultSrcM;
    RdW <= RdM;
    PCPlus4W <= PCPlus4M;
    end
    end

    
endmodule
