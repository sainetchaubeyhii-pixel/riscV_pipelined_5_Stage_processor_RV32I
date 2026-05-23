`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 04:31:35 PM
// Design Name: 
// Module Name: instruction_memory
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

module instruction_memory(
    input logic [31:0] A,
    output logic [31:0] RD
    );
    logic [31:0] mem [0:63];
    
    assign RD = mem[A[31:2]];
    
    initial begin
        for (int i = 0; i < 64; i++)
        mem[i] = 32'h00000013;
        

    $readmemh("program.hex", mem);
    
        $display("mem[0]=%h", mem[0]);
    $display("mem[1]=%h", mem[1]);
    $display("mem[2]=%h", mem[2]);
    $display("mem[3]=%h", mem[3]);
    $display("mem[4]=%h", mem[4]);
    
    if (mem[0] == 32'h00000013) begin
        $display(" ERROR: program.hex NOT LOADED");
    end else begin
        $display("program.hex loaded correctly");
    end

    $display("mem[0]=%h", mem[0]);
end
    endmodule
