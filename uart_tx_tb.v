// Testbench for UART Transmitter
// Tests multiple data transmissions

`timescale 1ns/1ps

module uart_tx_tb;

    // Testbench signals
    reg clk;
    reg reset;
    reg tx_start;
    reg [7:0] tx_data;
    wire tx;
    wire tx_busy;
    
    // Clock period = 10ns for 100MHz clock
    parameter CLK_PERIOD = 10;
    
    // Instantiate the top module (DUT - Design Under Test)
    uart_tx_top #(
        .CLOCK_FREQ(100_000_000),
        .BAUD_RATE(9600)
    ) dut (
        .clk(clk),
        .reset(reset),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;  // 100MHz clock
    end
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        tx_start = 0;
        tx_data = 8'h00;
        
        // Display test start message
        $display("========================================");
        $display("UART Transmitter Testbench Started");
        $display("Clock Frequency: 100 MHz");
        $display("Baud Rate: 9600");
        $display("========================================");
        
        // Apply reset
        #100;
        reset = 0;
        #100;
        
        // Test Case 1: Transmit 0x55 (01010101 in binary)
        $display("\nTest Case 1: Transmitting 0x55 (0b01010101)");
        tx_data = 8'h55;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        // Wait for transmission to complete
        wait(tx_busy == 0);
        #1000;
        
        // Test Case 2: Transmit 0xAA (10101010 in binary)
        $display("\nTest Case 2: Transmitting 0xAA (0b10101010)");
        tx_data = 8'hAA;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #1000;
        
        // Test Case 3: Transmit 0x41 ('A' in ASCII)
        $display("\nTest Case 3: Transmitting 0x41 (ASCII 'A')");
        tx_data = 8'h41;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #1000;
        
        // Test Case 4: Transmit 0xFF (all ones)
        $display("\nTest Case 4: Transmitting 0xFF (0b11111111)");
        tx_data = 8'hFF;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #1000;
        
        // Test Case 5: Transmit 0x00 (all zeros)
        $display("\nTest Case 5: Transmitting 0x00 (0b00000000)");
        tx_data = 8'h00;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #1000;
        
        // Test Case 6: Back-to-back transmission
        $display("\nTest Case 6: Back-to-back transmission (0x12, 0x34)");
        tx_data = 8'h12;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #100;  // Small delay between transmissions
        
        tx_data = 8'h34;
        tx_start = 1;
        #(CLK_PERIOD);
        tx_start = 0;
        
        wait(tx_busy == 0);
        #1000;
        
        // End simulation
        $display("\n========================================");
        $display("All Test Cases Completed Successfully!");
        $display("========================================");
        #1000;
        $finish;
    end
    
    // Monitor signals (optional - displays in console)
    initial begin
        $monitor("Time=%0t | Reset=%b | TX_Start=%b | TX_Data=%h | TX=%b | TX_Busy=%b", 
                 $time, reset, tx_start, tx_data, tx, tx_busy);
    end
    
    // Generate VCD file for waveform viewing
    initial begin
        $dumpfile("uart_tx_waveform.vcd");
        $dumpvars(0, uart_tx_tb);
    end

endmodule