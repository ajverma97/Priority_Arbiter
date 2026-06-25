`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.03.2025 18:56:57
// Design Name: 
// Module Name: priority_arbiter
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


module priority_arbiter(
input[3:0]  req,
input       clk,
input       rst,
output reg[3:0] grnt);

enum logic [2:0]{idle = 3'b000,
           s1   = 3'b001,
           s2   = 3'b010,
           s3   = 3'b011,
           s4   = 3'b100
}present_state,next_state;

always@(posedge clk)
    begin 
        if(rst)
        present_state <= idle;
        else 
        present_state <= next_state;
    end
    
always@(*)
    begin 
     next_state = present_state ;
     grnt[3:0]       =  4'b0000;
        case(present_state)
        idle : begin
             if(req[3:0] == 1 ) begin
                next_state = s1;
             end
             else if (req[3:0] == 2) begin
                next_state = s2; 
             end
             else if (req[3:0] == 4) begin 
                next_state = s3; end
             else if (req[3:0] == 8) begin
                next_state = s4; end
             else begin
                next_state = idle;
                end
        end
         s1 : begin
             if (req[0] == 1 )
             begin
                next_state = s1;
                grnt[3:0] = 0001; 
             end
             else
             begin 
               // grnt[3:0] = 0; 
                next_state = idle;
             end
        end
         s2 : begin
             if (req[1] == 1)
             begin
             next_state = s2;
             grnt[3:0] = 0010; 
             end
             else 
             begin
            // grnt[3:0] = 0; 
             next_state = idle;
             end
        end
         s3 : begin
             if (req[2] == 1 )
             begin
             next_state = s3;
             grnt[3:0] = 0100; 
             end
             else 
             begin
            // grnt[3:0] = 0; 
             next_state = idle;
             end
        end
         s4 : begin
             if (req[3] == 1 )
             begin
             next_state = s4;
             grnt[3:0] = 1000; 
             end
             else 
             begin
            // grnt[3:0] = 1000; 
             next_state = idle;
             end
        end
    default : next_state = present_state;
    endcase
    end
endmodule
