// FSM-based EVM Control, Anti-Duplicate Protection, and On-Chip Vote Tallying
module evm_control (
    input  wire       clk,
    input  wire       reset,
    input  wire       vote_enable,
    input  wire [2:0] candidate_btn,
    output reg  [3:0] display_value,
    output reg        vote_done,
    output reg        duplicate_vote,
    output reg  [7:0] count_c0,
    output reg  [7:0] count_c1,
    output reg  [7:0] count_c2
);
    localparam [1:0] S_IDLE      = 2'd0;
    localparam [1:0] S_READY     = 2'd1;
    localparam [1:0] S_VOTED     = 2'd2;

    reg [1:0] state = S_IDLE;

    // Valid vote requires exactly one candidate button pressed (one-hot)
    wire valid_onehot = (candidate_btn == 3'b001) ||
                        (candidate_btn == 3'b010) ||
                        (candidate_btn == 3'b100);
    wire any_btn = (candidate_btn != 3'b000);

    always @(posedge clk) begin
        if (reset) begin
            state          <= S_IDLE;
            display_value  <= 4'd0;
            vote_done      <= 1'b0;
            duplicate_vote <= 1'b0;
            count_c0       <= 8'd0;
            count_c1       <= 8'd0;
            count_c2       <= 8'd0;
        end else begin
            vote_done      <= 1'b0;
            duplicate_vote <= 1'b0;

            case (state)
                S_IDLE: begin
                    display_value <= 4'd0;
                    if (vote_enable) begin
                        state <= S_READY;
                    end
                end

                S_READY: begin
                    if (!vote_enable) begin
                        state <= S_IDLE;
                    end else if (valid_onehot) begin
                        case (candidate_btn)
                            3'b001: begin
                                count_c0      <= count_c0 + 8'd1;
                                display_value <= 4'd1;
                            end
                            3'b010: begin
                                count_c1      <= count_c1 + 8'd1;
                                display_value <= 4'd2;
                            end
                            3'b100: begin
                                count_c2      <= count_c2 + 8'd1;
                                display_value <= 4'd3;
                            end
                        endcase
                        vote_done <= 1'b1;
                        state     <= S_VOTED;
                    end
                end

                S_VOTED: begin
                    display_value <= 4'd4; // Confirmation indicator
                    if (!vote_enable) begin
                        state <= S_IDLE;
                    end else if (any_btn) begin
                        // Block duplicate attempts within the same voter authorization window
                        duplicate_vote <= 1'b1;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
