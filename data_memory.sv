`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 11:02:42 PM
// Design Name: 
// Module Name: data_memory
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


module data_memory#(parameter WIDTH = 32)( //ADDR AND DATA WIDTH
input logic clk,
input logic [WIDTH - 1:0] A,WD,
input logic WE,
input logic [3:0] ByteEn,
output logic [WIDTH - 1:0] RD
    );
    logic [WIDTH-1:0] mem [0:255];
    logic [WIDTH-1:0] RD_reg;

initial begin
//    mem[0] = 32'd0;
//    mem[1] = 32'd0;
    mem[0] = 32'd100;
    mem[1] = 32'd200;
    mem[2] = 32'd10;
    mem[7] = 32'd10;
end

//always_ff @(posedge clk) begin
//    if (WE)
//        mem[A[11:2]] <= WD;
//end
always_ff @(posedge clk) begin
if(WE) begin
    if (ByteEn[0])
     mem[A[9:2]][7:0]   <= WD[7:0]; //byte 0
    if (ByteEn[1])
     mem[A[9:2]][15:8]  <= WD[15:8]; //byte 1
    if (ByteEn[2])
     mem[A[9:2]][23:16] <= WD[23:16]; //byte 2
    if (ByteEn[3])
     mem[A[9:2]][31:24] <= WD[31:24]; //byte 3
     end
end
// if ka use kiya taaki 4 bytes write hoti hai sw mein,
// 2 hw mein, toh if wali saari ya 2 condition mein byteEn 1 ho skta hai

//assign RD = mem[A[11:2]];
assign RD = mem[A[9:2]];

endmodule
