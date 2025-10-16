// Top Module - Integrates Baud Rate Generator and UART Transmitter
// This is the main module for the UART TX system

module uart_tx_top #(
    parameter CLOCK_FREQ = 100_000_000,  // 100 MHz
    parameter BAUD_RATE = 9600            // 9600 bps
)(
    input wire clk,                
    input wire reset,              
    input wire tx_start,           
    input wire [7:0] tx_data,      
    output wire tx,                
    output wire tx_busy            
);

    // Internal signal for baud tick
    wire baud_tick;
    
    // Instantiation of Baud Rate Generator
    baud_rate_generator #(
        .CLOCK_FREQ(CLOCK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) baud_gen_inst (
        .clk(clk),
        .reset(reset),
        .tick(baud_tick)
    );
    
    // Instantiatiation of UART Transmitter
    uart_transmitter uart_tx_inst (
        .clk(clk),
        .reset(reset),
        .baud_tick(baud_tick),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy)
    );

endmodule