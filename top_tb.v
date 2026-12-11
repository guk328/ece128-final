`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module top_tb;
    reg clk;
    reg rst;
    reg p_req;
    wire [6:0] lights; 
    top DUT(.clk(clk), .rst(rst), .p_req(p_req), .lights(lights));
    
    always #2 clk = ~clk;
    initial begin
        $display("rst   p_req    |    lights");
        $monitor("%b    %b    |    %b", rst, p_req, lights);
                clk = 1'b0; rst = 1'b1; p_req = 0; #10;  // reset on, starts in s0
        rst = 1'b0;
        #1100;
        p_req = 1; #10;
        p_req = 0;
        #340;
        $finish;
    end
endmodule
