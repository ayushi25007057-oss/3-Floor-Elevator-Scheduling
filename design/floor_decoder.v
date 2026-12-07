module floor_decoder(
    input [1:0] floor,
    output reg [6:0] seg
);

// Common Cathode 7-Segment Display
// seg = {a,b,c,d,e,f,g}

always @(*) begin

    case(floor)

        2'b00: seg = 7'b0110000; // Floor 1
        2'b01: seg = 7'b1101101; // Floor 2
        2'b10: seg = 7'b1111001; // Floor 3

        default: seg = 7'b0000000; // Blank

    endcase

end

endmodule
