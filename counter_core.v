// counter_core.v
// Designer: [Your Name / Person 3]
// Function: The arithmetic heart of the programmable counter

module counter_core #(
    parameter WIDTH = 4 // Define the bit width as a parameter for easy modification
)(
    input  wire             clk,       // Clock signal
    input  wire             reset,     // Reset signal
    input  wire             enable,    // Enable signal (Hold logic)
    input  wire             load_en,   // External load signal
    input  wire             up_en,     // Count up signal
    input  wire             down_en,   // Count down signal
    input  wire [WIDTH-1:0] data_in,   // Value to be loaded
    output reg  [WIDTH-1:0] count_out  // Current counter value
);

    // Main arithmetic operation occurs on the rising edge of the clock
    always @(posedge clk) begin
        if (reset) begin
            // Reset the counter to zero (Highest Priority)
            count_out <= {WIDTH{1'b0}};

        end
        else if (enable) begin
            // If the counter is enabled, check operation priorities
            if (load_en) begin
                // Load operation has priority after Reset
                count_out <= data_in;
            end
            else if (up_en) begin
                // Increment operation
                count_out <= count_out + 1'b1;
            end
            else if (down_en) begin
                // Decrement operation
                count_out <= count_out - 1'b1;
            end
            // If no mode is selected (Hold), value remains unchanged automatically
        end
    end

endmodule