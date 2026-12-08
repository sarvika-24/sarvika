
module clock_divider (
    input wire clk,
    input wire reset,
    output reg slow_clk
);

    reg [25:0] count;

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

endmodule

