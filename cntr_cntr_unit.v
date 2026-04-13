module cntr_cntr_unit(
    input wire clk,      // 100MHz System Clock
    output reg out       // Slow Clock (approx 1Hz)
);

    reg [26:0] counter;

    always @(posedge clk) begin
        // Count to 50,000,000 (roughly 0.5 seconds high, 0.5s low = 1Hz)
        if (counter >= 50000000) begin
            counter <= 0;
            out <= ~out;
        end else begin
            counter <= counter + 1;
        end
    end

endmodule