`timescale 1ns/1ps

module testbench;
    // Define signals
    reg clk;
    reg reset;
    reg [3:0] counter;
    wire toggle;

    // Toggle signal (example of a derived signal)
    assign toggle = counter[0];

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10ns clock period
    end

    // Reset and counter logic
    initial begin
        reset = 1;
        counter = 0;
        #20 reset = 0; // Release reset after 20ns
    end

    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 0;
        else
            counter <= counter + 1;
    end

    // Dump waveform for GTKWave
    initial begin
        $dumpfile("testbench.vcd"); // Output waveform file
        $dumpvars(0, testbench);    // Dump all variables in this module
        #200 $finish;               // End simulation after 200ns
    end
endmodule
