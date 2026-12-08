// Common-Anode 7-Segment Display Driver for EVM Status & Candidate Readout
module seven_seg_display (
    input  wire [3:0] value,
    output reg  [7:0] Seven_Seg,
    output reg  [3:0] digit
);
    always @(*) begin
        digit = 4'b1110;
        case (value)
            4'd0:    Seven_Seg = 8'b11000000; // '0' (idle/ready)
            4'd1:    Seven_Seg = 8'b11111001; // '1' (candidate 1)
            4'd2:    Seven_Seg = 8'b10100100; // '2' (candidate 2)
            4'd3:    Seven_Seg = 8'b10110000; // '3' (candidate 3)
            4'd4:    Seven_Seg = 8'b10000000; // '8' / confirmation indicator
            default: Seven_Seg = 8'b11111111; // blank
        endcase
    end
endmodule
