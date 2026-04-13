`timescale 1ns / 1ps

module FSM_TB();

    // Inputs
    reg clk;       // Slow Clock
    reg clk_fast;  // Fast Clock (NEW)
    reg reset;
    reg g_f, f_f, s_f;
    reg emerg_in;

    // Outputs
    wire emerg_out;
    wire [3:0] disp_1, disp_2, disp_3, disp_4;

    // Parameters for readability
    parameter [1:0] Ground=2'b00, First=2'b01, Second=2'b10, Emergency=2'b11;

    // Instantiate the Unit Under Test (UUT)
    FSM uut (
        .clk(clk), 
        .clk_fast(clk_fast), // Connected the new port
        .reset(reset), 
        .g_f(g_f), 
        .f_f(f_f), 
        .s_f(s_f), 
        .emerg_in(emerg_in), 
        .disp_1(disp_1), 
        .disp_2(disp_2), 
        .disp_3(disp_3), 
        .disp_4(disp_4), 
        .emerg_out(emerg_out)
    );

    // Fast Clock Generation (Mimics 100MHz)
    initial begin
        clk_fast = 0;
        forever #5 clk_fast = ~clk_fast; // Toggles every 5ns
    end

    // Slow Clock Generation (Mimics 1Hz - sped up for simulation)
    // We make it faster than real life so we don't wait forever in simulation
    initial begin
        clk = 0;
        forever #50 clk = ~clk; // Toggles every 50ns
    end

    // Test Stimulus
    initial begin
        // Initialize Inputs
        g_f = 0; f_f = 0; s_f = 0; emerg_in = 0;
        reset = 1;

        // Wait for global reset
        #100;
        
        // 1. Release Reset
        #20 reset = 0;

        // 2. Press "First Floor" Button (Momentary Pulse)
        // Since we have a fast clock now, even a short pulse works!
        #30 f_f = 1;
        #20 f_f = 0; // Released quickly

        // Wait to see the elevator move (needs Slow Clock edges)
        #200; 

        // 3. Press "Second Floor" Button
        #30 s_f = 1;
        #20 s_f = 0;
        
        #200;

        // 4. Trigger Emergency
        #30 emerg_in = 1;
        #100;
        emerg_in = 0;

        // 5. Stop Simulation
        #100 $stop;
    end

endmodule