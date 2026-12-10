`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module clock_divider( //sends a pulse every second
    input clk,
    input rst,
    output reg en
);

    reg [26:0] count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            count <= 0;
            en <= 0;
        end
        else if (count == 99_999_999) begin
            count <= 0;
            en <= 1;
        end
        else begin
            count <= count + 1;
            en <= 0;
        end
    end

endmodule