`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:07:40 PM
// Design Name: 
// Module Name: mux_ex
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


module mux_ex(
input logic [31:0] SrcBE_mux,
input logic [31:0] ImmExtE_r,
input logic ALUSrcE,
output logic [31:0] SrcBE
    );
    
   always_comb begin
    case (ALUSrcE)
        1'b0: SrcBE = SrcBE_mux;
        1'b1: SrcBE = ImmExtE_r;
        default: SrcBE = SrcBE_mux; 
    endcase
end
    
endmodule
