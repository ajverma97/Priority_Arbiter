`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.03.2025 21:03:34
// Design Name: 
// Module Name: priority_arbiter_tb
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


module priority_arbiter_tb();
reg[3:0]  req ;
reg       clk ;
reg       rst ;
wire[3:0] grnt;
reg[3:0]  x   ;
reg[3:0]  local_grant = 0000;
 
priority_arbiter dut(req,clk,rst,grnt);

task initilize();
req = 0;
//rst = 0;
//clk = 0;
endtask

task reset();
rst = 0;
@(posedge clk)
rst = 1;
repeat(2)@(posedge clk);
rst = 0;
endtask

task insert (input [3:0] val);
$display("val:%0d",val);
@(posedge clk) 
req = val;
@(posedge clk);
@(posedge clk);
endtask

task compare (input [3:0] op);
@(posedge clk)
if (op == grnt)
$display ("DUT is working :0b local_grant :%0b", grnt,op);
else 
$display ("DUT is not working :0b local_grant :%0b", grnt,op);
endtask

initial begin 
    clk = 0;
forever #10 clk = ~clk;
end

initial begin 
initilize();
reset();
/*repeat(10)
       begin 
          x = ({$random}%10) + 9; //0 to n-1
          if (x > 15)
            insert(4'b0000);
          else 
            insert(x);
       end*/
 //1st
x = 4'b0001;
insert(x);
local_grant[1] = 1'b1;
compare(local_grant);
//2nd
x = 4'b0010;
insert(x);
//local_grant   = b0000;
compare(local_grant);
//3rd
x = 4'b0100;
insert(x);
local_grant   = 4'b0001;
compare(local_grant);

//4th
x = 4'b1000;
insert(x);
local_grant   = 1'b0001;
compare(local_grant);

#200 $finish();
end

endmodule
