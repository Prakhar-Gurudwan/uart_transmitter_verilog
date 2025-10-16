// UART Transmitter Module
// Transmits 8-bit data with 1 start bit, 8 data bits, and 1 stop bit

module uart_transmitter (
    input wire clk,           
    input wire reset,         
    input wire baud_tick,
    input wire tx_start,      
    input wire [7:0] tx_data, 
    output reg tx,            
    output reg tx_busy        
);

    // State definitions
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;
    
    // State registers
    reg [1:0] state, next_state;
    reg [2:0] bit_index;      // Tracks which bit is being sent (0-7)
    reg [7:0] tx_data_reg;    // Register to hold data during transmission
    
    // State machine - Sequential logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
        end
        else begin
            state <= next_state;
        end
    end
    
    // State machine - Combinational logic (Next state and outputs)
    always @(*) begin
        // Default values
        next_state = state;
        
        case (state)
            IDLE: begin
                if (tx_start) begin
                    next_state = START;
                end
            end
            
            START: begin
                if (baud_tick) begin
                    next_state = DATA;
                end
            end
            
            DATA: begin
                if (baud_tick && bit_index == 7) begin
                    next_state = STOP;
                end
            end
            
            STOP: begin
                if (baud_tick) begin
                    next_state = IDLE;
                end
            end
            
            default: next_state = IDLE;
        endcase
    end
    
    // Data transmission logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            tx <= 1'b1;           // UART idle state is HIGH
            tx_busy <= 1'b0;
            bit_index <= 0;
            tx_data_reg <= 8'b0;
        end
        else begin
            case (state)
                IDLE: begin
                    tx <= 1'b1;       // Keep TX line HIGH in idle
                    tx_busy <= 1'b0;
                    bit_index <= 0;
                    
                    if (tx_start) begin
                        tx_data_reg <= tx_data;  // Latch input data
                        tx_busy <= 1'b1;
                    end
                end
                
                START: begin
                    tx <= 1'b0;       // Start bit is LOW
                    tx_busy <= 1'b1;
                end
                
                DATA: begin
                    tx <= tx_data_reg[bit_index];  // Send LSB first
                    tx_busy <= 1'b1;
                    
                    if (baud_tick) begin
                        if (bit_index < 7)
                            bit_index <= bit_index + 1;
                        else
                            bit_index <= 0;
                    end
                end
                
                STOP: begin
                    tx <= 1'b1;       // Stop bit is HIGH
                    tx_busy <= 1'b1;
                    
                    if (baud_tick) begin
                        tx_busy <= 1'b0;
                    end
                end
                
                default: begin
                    tx <= 1'b1;
                    tx_busy <= 1'b0;
                end
            endcase
        end
    end

endmodule