`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2026 06:34:09 PM
// Design Name: 
// Module Name: store_extension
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


module store_extension(
input logic [1:0] StoreTypeM,Addr_low,
input logic [31:0] WriteData,
output logic [31:0] WriteDataOut,
output logic [3:0] ByteEn
    );
    
    always_comb begin
    WriteDataOut = 32'h0;
    ByteEn = 4'b0000;
    
    case(StoreTypeM) 
    //sb
    2'b00 : begin 
    
    case(Addr_low)
    2'b00 : begin
    WriteDataOut = {24'b0,WriteData[7:0]};
    ByteEn = 4'b0001;
    end
    
    2'b01 : begin
    WriteDataOut = {16'b0,WriteData[7:0],8'b0};
    ByteEn = 4'b0010;
    end
    
    2'b10 : begin
    WriteDataOut = {8'b0,WriteData[7:0],16'b0};
    ByteEn = 4'b0100;
    end
    
    2'b11 : begin
    WriteDataOut = {WriteData[7:0],24'b0};
    ByteEn = 4'b1000;
    end
    
    endcase
    end
    
    2'b01 : begin //sh
    case(Addr_low)
    
    2'b00 : begin
    WriteDataOut = {16'b0,WriteData[15:0]};
    ByteEn = 4'b0011;
    end
    
    2'b10 : begin
    WriteDataOut = {WriteData[15:0],16'b0};
    ByteEn = 4'b1100;
    end
    
    default : begin
    WriteDataOut = 32'b0;
    ByteEn = 4'b0000;
    end
    
    endcase
    end
    
    2'b10 : begin //sw
    WriteDataOut = WriteData;
    ByteEn = 4'b1111;
    end
    
    default : begin
    WriteDataOut = 32'h0;
    ByteEn = 4'b0000;
    end
    
    endcase
    end
endmodule
