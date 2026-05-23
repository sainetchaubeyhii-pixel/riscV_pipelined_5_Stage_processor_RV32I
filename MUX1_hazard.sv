`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/23/2026 12:58:55 AM
// Design Name: 
// Module Name: MUX1_hazard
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


module MUX1_hazard(
input logic [31:0] RD1E,ResultW,ALUResultM,
input logic [1:0] ForwardAE,
output logic [31:0] SrcAE
    );
    
always_comb begin
  case (ForwardAE)
    2'b00: SrcAE = RD1E;
    2'b10: SrcAE = ALUResultM;
    2'b01: SrcAE = ResultW;
    default: SrcAE = RD1E;
  endcase
  end
  
endmodule
