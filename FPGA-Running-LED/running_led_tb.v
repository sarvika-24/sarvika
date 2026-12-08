
`timescale 1ns/1ps

module running_led_tb;

    reg clk;
    reg reset;
    reg [1:0] sw;
    wire [15:0] led;

    // Instantiate DUT
    running_led uut (
        .clk(clk),
        .reset(reset),
        .sw(sw),
        .led(led)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        sw = 2'b00;

        #20;
        reset = 0;

        // Right shift
        sw = 2'b00;
        #600;

        // Left shift
        sw = 2'b01;
        #600;

        // Alternate LEDs
        sw = 2'b10;
        #600;

        // All LEDs blinking
        sw = 2'b11;
        #600;

        // Reset test
        reset = 1;
        #20;
        reset = 0;

        #100;
        $finish;

    end

    initial begin
        $monitor("Time=%0t | SW=%b | Reset=%b | LED=%b",
                  $time, sw, reset, led);
    end

endmodule
