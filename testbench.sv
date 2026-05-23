`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/21/2026 01:24:57 AM
// Design Name: 
// Module Name: testbench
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


module testbench;
logic clk;
logic rst;

riscv_pipeline_processor ppt(.clk(clk),.rst(rst));

//initial begin
//    // Initialize register file manually
//        ppt.ID_stage.register_file.reg_mem[1] = 32'd7;
//end

initial
begin
clk = 0;
forever #5 clk = ~clk;
end

initial
begin 
rst = 1'b1;
#10;

@(posedge clk);
rst = 1'b0;
#1000;
$finish;
end

endmodule
