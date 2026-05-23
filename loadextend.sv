`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2026 12:13:56 AM
// Design Name: 
// Module Name: loadextend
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


module loadextend(
    input  logic [31:0] ReadDataM,
    input  logic [1:0]  AddrLow,
    input  logic [2:0]  LoadTypeM,
    output logic [31:0] LoadDataM
);

logic [7:0]  byte_data;
logic [15:0] half_data;

always_comb begin
    case (AddrLow)
        2'b00: byte_data = ReadDataM[7:0];
        2'b01: byte_data = ReadDataM[15:8];
        2'b10: byte_data = ReadDataM[23:16];
        2'b11: byte_data = ReadDataM[31:24];
        default: byte_data = 8'b0;
    endcase
end

always_comb begin
    case (AddrLow[1])
        1'b0: half_data = ReadDataM[15:0];
        1'b1: half_data = ReadDataM[31:16];
        default: half_data = 16'b0;
    endcase
end

always_comb begin
    case (LoadTypeM)
        3'b000: LoadDataM = ReadDataM;                         // lw
        3'b001: LoadDataM = {{24{byte_data[7]}}, byte_data};  // lb
        3'b010: LoadDataM = {{16{half_data[15]}}, half_data}; // lh
        3'b011: LoadDataM = {24'b0, byte_data};               // lbu
        3'b100: LoadDataM = {16'b0, half_data};               // lhu
        default: LoadDataM = ReadDataM;
    endcase
end

endmodule
