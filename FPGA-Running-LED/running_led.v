
module running_led (
    input wire clk,
    input wire reset,
    input wire [1:0] sw,
    output reg [15:0] led
);

    reg [25:0] count;
    reg slow_clk;

    // Clock divider: 100 MHz to 1 Hz
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            count <= 0;
            slow_clk <= 0;
        end
        else begin
            if (count == 26'd49_999_999) begin
                count <= 0;
                slow_clk <= ~slow_clk;
            end
            else begin
                count <= count + 1;
            end
        end
    end

    // LED pattern control using case statement
    always @(posedge slow_clk or posedge reset) begin
        if (reset) begin
            led <= 16'b0000000000000000;
        end
        else begin
            case (sw)

                // Right shift
                2'b00: begin
                    if (led == 0)
                        led <= 16'b1000000000000000;
                    else if (led[0])
                        led <= 16'b1000000000000000;
                    else
                        led <= led >> 1;
                end

                // Left shift
                2'b01: begin
                    if (led == 0)
                        led <= 16'b0000000000000001;
                    else if (led[15])
                        led <= 16'b0000000000000001;
                    else
                        led <= led << 1;
                end

                // Alternate LEDs
                2'b10: begin
                    led <= ~led;
                    if (led == 0)
                        led <= 16'b1010101010101010;
                end

                // All LEDs blinking
                2'b11: begin
                    led <= ~led;
                end

                default: led <= 16'b0;

            endcase
        end
    end

endmodule

