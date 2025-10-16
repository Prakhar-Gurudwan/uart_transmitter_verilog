// Baud Rate Generator Module
// Generates a tick pulse at the desired baud rate

module baud_rate_generator #(
    parameter CLOCK_FREQ = 100_000_000,  // 100 MHz system clock
    parameter BAUD_RATE = 9600            // 9600 baud rate
)(
    input wire clk,           // System clock
    input wire reset,         // Active high reset
    output reg tick           // Baud rate tick output
);

    // Calculating the number of clock cycles per baud tick
    // For 100MHz clock and 9600 baud: 100,000,000 / 9600 = 10,416
    localparam MAX_COUNT = CLOCK_FREQ / BAUD_RATE;
    
    // Counter to divide clock
    reg [15:0] counter;
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 0;
            tick <= 0;
        end
        else begin
            if (counter == MAX_COUNT - 1) begin
                counter <= 0;
                tick <= 1;  // Generate tick pulse
            end
            else begin
                counter <= counter + 1;
                tick <= 0;
            end
        end
    end

endmodule