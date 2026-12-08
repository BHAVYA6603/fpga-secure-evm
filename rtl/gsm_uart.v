// UART TX Status Reporter for GSM / External Logger ('V' = vote_done, 'D' = duplicate_vote)
module gsm_uart #(
    parameter integer CLK_FREQ_HZ = 100_000_000,
    parameter integer BAUD_RATE   = 9600
) (
    input  wire clk,
    input  wire vote_done,
    input  wire duplicate_vote,
    output reg  tx = 1'b1
);
    localparam integer CLKS_PER_BIT = CLK_FREQ_HZ / BAUD_RATE;

    reg        active    = 1'b0;
    reg [15:0] clk_cnt   = 16'd0;
    reg [3:0]  bit_pos   = 4'd0;
    reg [9:0]  tx_frame  = 10'b1111111111;

    always @(posedge clk) begin
        if (!active) begin
            tx <= 1'b1;
            if (vote_done) begin
                tx_frame <= {1'b1, 8'h56, 1'b0}; // 'V'
                active   <= 1'b1;
                clk_cnt  <= 16'd0;
                bit_pos  <= 4'd0;
            end else if (duplicate_vote) begin
                tx_frame <= {1'b1, 8'h44, 1'b0}; // 'D'
                active   <= 1'b1;
                clk_cnt  <= 16'd0;
                bit_pos  <= 4'd0;
            end
        end else begin
            tx <= tx_frame[bit_pos];
            if (clk_cnt < CLKS_PER_BIT - 1) begin
                clk_cnt <= clk_cnt + 16'd1;
            end else begin
                clk_cnt <= 16'd0;
                if (bit_pos < 4'd9) begin
                    bit_pos <= bit_pos + 4'd1;
                end else begin
                    active <= 1'b0;
                    tx     <= 1'b1;
                end
            end
        end
    end
endmodule
