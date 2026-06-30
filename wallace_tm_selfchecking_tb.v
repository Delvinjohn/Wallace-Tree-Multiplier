`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/25/2026 06:31:46 PM
// Design Name: 
// Module Name: wallace_tm_tb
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


module wallace_tm_tb;

reg [3:0] A,B;
wire [7:0] P;

Wallace_tm dut(.A(A), .B(B), .P(P));
integer i,j;
integer error_count;

initial
  begin
    error_count=0;
   
    for(i=0;i<16;i=i+1) begin 
        
        for(j=0;j<16;j=j+1) begin
           A=i;
           B=j; #1;
           if(P!=(A*B))begin
             error_count=error_count+1;
             $display("ERROR: A=%d B=%d Expected=%d Got=%d",
                         A, B, A*B, P); 
           end    
        end  
             
    end   
    
    if(error_count==0)
         $display("Pass:; All 256 test cases passed");
    else
         $display("Fail: %d test cases failed", error_count);
    $finish;
    
  end
endmodule
