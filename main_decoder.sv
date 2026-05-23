`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/20/2026 05:48:50 PM
// Design Name: 
// Module Name: main_decoder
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

module main_decoder(
input    logic [6:0] op,
input    logic [2:0] funct3, //new  
output logic [1:0] ResultSrc,
output logic MemWrite,
output logic Branch, ALUSrc,
output logic RegWrite, Jump,
output logic [2:0] ImmSrc,
output logic [1:0] ALUOp,
output logic [2:0] LoadTypeE, //new
output logic [1:0] StoreType,
output logic [2:0] BranchType,
output logic Jalr,Lui,Auipc
);
logic [11:0] controls;
    assign {RegWrite, ImmSrc, ALUSrc, MemWrite,
                  ResultSrc, Branch, ALUOp, Jump} = controls;
    always_comb begin
      controls = 12'b0;
      LoadTypeE = 3'b000;
      StoreType = 2'b10;
      BranchType = 3'b000;
      Jalr        = 1'b0;
       case(op)
      
      //LOAD
          7'b0000011: begin
           // RegWrite_ImmSrc_ALUSrc_MemWrite_ResultSrc_Branch_ALUOp_Jump
          controls = 12'b1_000_1_0_01_0_00_0; // all load instr.
          case(funct3)
                3'b000 : LoadTypeE = 3'b001; //lb
                3'b001: LoadTypeE = 3'b010; // lh
                3'b010: LoadTypeE = 3'b000; // lw
                3'b100: LoadTypeE = 3'b011; // lbu
                3'b101: LoadTypeE = 3'b100; // lhu
                default: LoadTypeE = 3'b000;
            endcase
        end
        //STORE
          7'b0100011: begin
          controls = 12'b0_001_1_1_00_0_00_0; 
          case(funct3)
                3'b000 : StoreType = 2'b00; //sb
                3'b001: StoreType = 2'b01; // sh
                3'b010: StoreType = 2'b10; // sw
                default: StoreType = 2'b10;
            endcase
        end
        
        7'b1100011: begin
        controls = 12'b0_010_0_0_00_1_01_0; // branch
        case(funct3)
            3'b000 : BranchType = 3'b000;//beq
            3'b001 : BranchType = 3'b001;//bne
            3'b100 : BranchType = 3'b010;//blt
            3'b101 : BranchType = 3'b011;//bge
            3'b110 : BranchType = 3'b100;//bltu
            3'b111 : BranchType = 3'b101;//bgeu
            default : BranchType = 3'b000;
            endcase
            end
            
          7'b0110011: controls = 12'b1_000_0_0_00_0_10_0; // R-type
          7'b0010011: controls = 12'b1_000_1_0_00_0_10_0; // I-type ALU
          7'b1101111: controls = 12'b1_011_0_0_10_0_00_1; // jal
          
          7'b0110111: begin
          controls = 12'b1_100_1_0_00_0_00_0; // lui
          Lui = 1'b1;
          end
          
          7'b0010111: begin
          controls = 12'b1_100_1_0_00_0_00_0; // auipc
            Auipc = 1'b1;
            end
            
          7'b1100111: begin
         controls = 12'b1_000_1_0_10_0_00_1;
         Jalr = 1'b1;
            end
          default:    controls = 12'b0;
        endcase
        end
endmodule
