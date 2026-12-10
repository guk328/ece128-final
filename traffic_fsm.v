`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Madeline and Guranaad
//////////////////////////////////////////////////////////////////////////////////


module traffic_fsm (
    input clk,
    input rst,
    input en,
    input p_req,
    output reg [6:0] lights
);

    reg [2:0] state;
    reg [2:0] next_state;
    reg [4:0] counter;

    localparam S0 = 3'b000,
               S1 = 3'b001,
               S2 = 3'b010,
               S3 = 3'b011,
               S4 = 3'b100,
               S5 = 3'b101,
               S6 = 3'b110,
               S7 = 3'b111;

    //sequential logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
            counter <= 0;
        end

        else if (en) begin
            if (state != next_state) begin
                state <= next_state;
                counter <= 0;
            end
            else begin
                counter <= counter + 1;
            end
        end
        
    end

    //NS
    always @(*) begin
        case (state)
            S0: begin
                if (counter == 29)
                    next_state = S2;
                else if (p_req == 1) 
                    next_state = S1;
                else
                    next_state = S0;
            end
            
            S1: begin
                if (counter == 9) 
                    next_state = S0;
                else
                    next_state = S1;
            end
            
            S2: begin
                if (counter == 29) 
                    next_state = S3;
                else
                    next_state = S2;
            end
            
            S3: begin
                if (counter == 4) 
                    next_state = S4;
                else
                    next_state = S3;
            end
            
            S4: begin
                if (counter == 29)
                    next_state = S6;
                else if (p_req == 1) 
                    next_state = S5;
                else
                    next_state = S4;
            end
            
            S5: begin
                if (counter == 9) 
                    next_state = S4;
                else
                    next_state = S5;
            end
            
            S6: begin
                if (counter == 29) 
                    next_state = S7;
                else
                    next_state = S6;
            end
            
            S7: begin
                if (counter == 4) 
                    next_state = S0;
                else
                    next_state = S7;
            end

            default: next_state = S0;
        endcase
    end

    //output logic
    always @(*) begin
        case (state)
            S0: lights = 7'b1001000;
            S1: lights = 7'b1001001;
            S2: lights = 7'b0011000;
            S3: lights = 7'b0101000;
            S4: lights = 7'b1001000;
            S5: lights = 7'b1001001;
            S6: lights = 7'b1000010;
            S7: lights = 7'b1000100;
            default: lights = 7'b1001000;
        endcase
    end

endmodule