`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:34:50 PM
// Design Name: 
// Module Name: IF_top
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

module register_file #(DATA_WIDTH = 32)(
input clk,
input logic [4:0] A1,A2,A3,
input logic WE3,//write enable port
input logic [DATA_WIDTH - 1:0] WD3, //write_data
output logic [DATA_WIDTH - 1:0] RD1,RD2
    );
    
    logic [DATA_WIDTH - 1:0] reg_mem[0:31]; // 32 bit width of reg_mem because DATA_WIDTH IS 32
    integer i;
    
    
    initial
    begin
    for(i = 0; i < 32; i++) begin
    reg_mem[i] = 0;
    end
        // debug values

//    reg_mem[1] = 10;
//    reg_mem[2] = 20;
//    reg_mem[3] = 30;
//    reg_mem[4] = 40;
//    reg_mem[1] = 10;
//    reg_mem[2] = 20;
//    reg_mem[3] = 30;
//    reg_mem[4] = 40;
//    reg_mem[1] = -5;
//    reg_mem[2] = -3;
//    reg_mem[3] = 2;
//    reg_mem[4] = 1;
//    reg_mem[5] = 32'd5;
//    reg_mem[6] = 32'd6;
//    reg_mem[9] = 32'd9;
//    reg_mem[10] = 32'd10;
//    reg_mem[12] = 32'd100;
//    reg_mem[13] = 32'd5;
//    reg_mem[14] = 32'd4;
//    reg_mem[15] = 32'd3;
//    reg_mem[16] = 32'd2;
//    reg_mem[17] = 32'd1;
//    reg_mem[18] = 32'd1;
    end
    
    
always_ff @(posedge clk) begin
    if (WE3 && (A3 != 0))
        reg_mem[A3] <= WD3;
end
    
//   assign RD1 = (A1 != 0) ? reg_mem[A1] : 0;
//   assign RD2 = (A2 != 0) ? reg_mem[A2] : 0;
assign RD1 = (A1 != 0) ? 
             ((WE3 && (A3 == A1)) ? WD3 : reg_mem[A1]) : 0;

assign RD2 = (A2 != 0) ? 
             ((WE3 && (A3 == A2)) ? WD3 : reg_mem[A2]) : 0;
    
endmodule