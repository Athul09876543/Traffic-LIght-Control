`timescale 1ns / 1ps

module TLC(
    input CLK, RST,
    output reg RED, GREEN, YELLOW
);

    // States
    parameter GO     = 2'b00;
    parameter WAIT   = 2'b01;
    parameter STOP   = 2'b10;
    parameter WAIT_2 = 2'b11;
    parameter TIME_G = 10;
    parameter TIME_W = 5;
    parameter TIME_S = 10;

    reg [1:0] current_state, next_state; 
    reg [26:0] counter;     // clock divider counter
    reg [7:0]  time_counter; // state duration counter
    wire clkn;

    // Clock divider (slow clock)
    always @(posedge CLK or posedge RST) begin
        if (RST)
            counter <= 0;
        else
            counter <= counter + 1;
    end
    assign clkn = counter[26]; // divided clock

    // FSM
    always @(posedge clkn or posedge RST) begin
        if (RST) begin
            current_state <= GO;
            time_counter  <= TIME_G;
            RED    <= 0;
            GREEN  <= 1;
            YELLOW <= 0;
        end else begin
            if (time_counter == 0) begin
                current_state <= next_state;
                case (next_state)
                    GO: begin
                        RED    <= 0;
                        GREEN  <= 1;
                        YELLOW <= 0;
                        time_counter <= TIME_G;
                    end
                    WAIT: begin
                        RED    <= 0;
                        GREEN  <= 0;
                        YELLOW <= 1;
                        time_counter <= TIME_W;
                    end
                    STOP: begin
                        RED    <= 1;
                        GREEN  <= 0;
                        YELLOW <= 0;
                        time_counter <= TIME_S;
                    end
                    WAIT_2: begin
                        RED    <= 0;
                        GREEN  <= 0;
                        YELLOW <= 1;
                        time_counter <= TIME_W;
                    end
                endcase
            end else begin
                time_counter <= time_counter - 1;
            end
        end
    end

    always @(*) begin
        case (current_state)
            GO:     next_state = WAIT;
            WAIT:   next_state = STOP;
            STOP:   next_state = WAIT_2;
            WAIT_2: next_state = GO;
            default: next_state = GO;
        endcase
    end

endmodule
