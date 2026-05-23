`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 05:14:27 PM
// Design Name: 
// Module Name: extend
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


module extend(
input  logic [31:7] InstrD,
input  logic [2:0]  ImmSrcD,
output logic [31:0] ImmExtD
);

always_comb begin
    case (ImmSrcD)
    // I-type (addi, lw)
    3'b000: 
        ImmExtD = {{20{InstrD[31]}}, InstrD[31:20]};

    // S-type (sw)
    3'b001:
        ImmExtD = {{20{InstrD[31]}}, InstrD[31:25], InstrD[11:7]};

    // B-type (branch)
    3'b010:
        ImmExtD = {{19{InstrD[31]}},
                   InstrD[31],
                   InstrD[7],
                   InstrD[30:25],
                   InstrD[11:8],
                   1'b0};

    // J-type (jal)
    3'b011:
        ImmExtD = {{11{InstrD[31]}},
                   InstrD[31],
                   InstrD[19:12],
                   InstrD[20],
                   InstrD[30:21],
                   1'b0};
                   
        // U-type 
        3'b100 : ImmExtD = {InstrD[31:12],12'b0};           

    default:
        ImmExtD = 32'h0;
    endcase
end

endmodule

