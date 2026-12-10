`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module top(
    input clk, rst, p_req,
    output [6:0] lights
    );
    
    wire en;
    
    
    clock_divider uut1 (.clk(clk), .rst(rst), .en(en));
    
    traffic_fsm uut2 (.clk(clk), .rst(rst), .en(en), .p_req(p_req), .lights(lights));
    
    
endmodule