`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/23/2026 12:17:56 AM
// Design Name: 
// Module Name: Hazard_Unit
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


module Hazard_Unit(RS1E,RS2E,RegWriteM,RdM,RegWriteW,RdW,ResultSrcE0,RdE,
RS1D,RS2D,PCSrcE,ForwardAE,ForwardBE,FlushE,StallD,StallF,FlushD);

input logic [4:0] RS1E,RS2E;
input logic       RegWriteM;
input logic [4:0] RdM;
input logic       RegWriteW;
input logic [4:0] RdW;
input logic ResultSrcE0;
input logic [4:0] RdE;
input logic [4:0] RS1D,RS2D;
input logic PCSrcE;
output logic [1:0] ForwardAE,ForwardBE;
output logic FlushE,StallD,StallF,FlushD;


logic lwStall;


always_comb 
begin
//forward A
//if(((RS1E == RdM) && RegWriteM) && (RS1E != 0)) //then forward from Memory Stage
if((RS1E == RdM) && RegWriteM && (RdM != 0))
ForwardAE = 2'b10;
//else if(((RS1E == RdW) && RegWriteW) && (RS1E != 0))
else if((RS1E == RdW) && RegWriteW && (RdW != 0))
ForwardAE = 2'b01; //Forward from writeback stage
else
ForwardAE = 2'b00; //No forwarding Using RF Output 

//forward B
if((RS2E == RdM) && RegWriteM && (RdM != 0))
ForwardBE = 2'b10;
else if((RS2E == RdW) && RegWriteW && (RdW != 0))
ForwardBE = 2'b01; 
else
ForwardBE = 2'b00;
end

assign lwStall = ResultSrcE0 & (RdE != 0) & ((RS1D == RdE) | (RS2D == RdE));
assign StallF = lwStall;
assign StallD = lwStall;
assign FlushE = lwStall | PCSrcE;
assign FlushE = PCSrcE;
assign FlushD = PCSrcE;
endmodule
