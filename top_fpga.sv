`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/21/2026 11:48:15 PM
// Design Name: 
// Module Name: top_fpga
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

module top_fpga(
    input logic clk,
    input logic rst_btn,
    output logic [6:0] seg,
    output logic [3:0] an,
    output logic [7:0] led
);

    // Reset sync
    logic rst_sync1, rst_sync2;
    always_ff @(posedge clk) begin
        rst_sync1 <= rst_btn;
        rst_sync2 <= rst_sync1;
    end
    logic rst = rst_sync2;

    // Clock divider
    logic slow_clk;
    logic [25:0] counter;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            slow_clk <= 0;
        end else begin
            counter <= counter + 1;
            slow_clk <= counter[25];
        end
    end

    // CPU signals
    logic [31:0] ResultW;
    logic [4:0] RdW;
    logic RegWriteW;

    // CPU
    riscv_pipeline_processor cpu (
        .clk(slow_clk),
        .rst(rst),
        .ResultW(ResultW),
        .RdW(RdW),
        .RegWriteW(RegWriteW)
    );

    // LED debug
assign led = ResultW[7:0];
    // 7-seg display
seven_seg_controller display (
    .clk(clk),
    .rst(rst),
    .data(16'h1234),   // force value
    .seg(seg),
    .an(an)
);

endmodule
