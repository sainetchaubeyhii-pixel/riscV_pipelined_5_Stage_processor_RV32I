`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/23/2026 01:08:55 AM
// Design Name: 
// Module Name: MUX2_Hazard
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


module MUX2_Hazard(
input logic [31:0] RD2E,ResultW,ALUResultM,
input logic [1:0] ForwardBE,
output logic [31:0] SrcBE_mux
    );
    
    always_comb begin
  case (ForwardBE)
    2'b00: SrcBE_mux = RD2E;
    2'b10: SrcBE_mux = ALUResultM;
    2'b01: SrcBE_mux = ResultW;
    default: SrcBE_mux = RD2E;
  endcase
end
endmodule
