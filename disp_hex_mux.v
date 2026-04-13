module disp_hex_mux (
    input wire clk,
    input wire reset,
    input wire [3:0] hex7, hex6, hex5, hex4, // NEW: Left side inputs
    input wire [3:0] hex3, hex2, hex1, hex0, // Right side inputs
    input wire [3:0] dp_in,
    output reg [7:0] an,                     // UPDATED: 8 Anodes now
    output reg [7:0] sseg
);

    reg [19:0] refresh_counter;
    reg [2:0]  digit_select; // UPDATED: 3 bits to count 0-7
    reg [3:0]  hex_digit;

    always @(posedge clk or posedge reset) begin
        if (reset) refresh_counter <= 0;
        else       refresh_counter <= refresh_counter + 1;
    end

    // Use bits [19:17] to switch between 8 digits
    always @(*) begin
        digit_select = refresh_counter[19:17];
        case (digit_select)
            3'b000: begin an = 8'b11111110; hex_digit = hex0; end // Rightmost
            3'b001: begin an = 8'b11111101; hex_digit = hex1; end
            3'b010: begin an = 8'b11111011; hex_digit = hex2; end
            3'b011: begin an = 8'b11110111; hex_digit = hex3; end
            3'b100: begin an = 8'b11101111; hex_digit = hex4; end 
            3'b101: begin an = 8'b11011111; hex_digit = hex5; end
            3'b110: begin an = 8'b10111111; hex_digit = hex6; end
            3'b111: begin an = 8'b01111111; hex_digit = hex7; end // Leftmost
        endcase
    end

    // Decoder
    always @(*) begin
        case (hex_digit)
            4'h0: sseg = 8'b11000000; // 0
            4'h1: sseg = 8'b11111001; // 1
            4'h2: sseg = 8'b10100100; // 2
            4'h3: sseg = 8'b10110000; // 3
            4'h4: sseg = 8'b10011001; // 4
            4'h5: sseg = 8'b10010010; // 5 
            4'h6: sseg = 8'b10000010; // 6
            4'h7: sseg = 8'b11111000; // 7
            4'h8: sseg = 8'b11000110; // 8
            4'h9: sseg = 8'b10101011; // 9
            
            // Custom Letters
            4'hA: sseg = 8'b10001001; // H
            4'hE: sseg = 8'b10000110; // E (standard letter)
            4'hB: sseg = 8'b11000111; // L
            4'hC: sseg = 8'b10001100; // P
            4'hD: sseg = 8'b11000110; // C
            
            4'hF: sseg = 8'b11111111; // N 
            
            
            
            default: sseg = 8'b11111111; // OFF (Blank)
        endcase
    end
endmodule