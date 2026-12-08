// Top-Level Secure FPGA-Based Electronic Voting Machine
module fpgaevm #(
    parameter integer CLK_FREQ_HZ = 100_000_000,
    parameter integer BAUD_RATE   = 9600
) (
    input  wire       clk,
    input  wire       vote_enable,
    input  wire       reset,
    input  wire [2:0] candidate_btn,
    output wire [7:0] Seven_Seg,
    output wire [3:0] digit,
    output wire       tx,
    output wire       led_debug
);
    wire [3:0] display_value;
    wire       vote_done;
    wire       duplicate_vote;
    wire [7:0] count_c0;
    wire [7:0] count_c1;
    wire [7:0] count_c2;

    evm_control CTRL (
        .clk            (clk),
        .reset          (reset),
        .vote_enable    (vote_enable),
        .candidate_btn  (candidate_btn),
        .display_value  (display_value),
        .vote_done      (vote_done),
        .duplicate_vote (duplicate_vote),
        .count_c0       (count_c0),
        .count_c1       (count_c1),
        .count_c2       (count_c2)
    );

    seven_seg_display DISP (
        .value     (display_value),
        .Seven_Seg (Seven_Seg),
        .digit     (digit)
    );

    gsm_uart #(
        .CLK_FREQ_HZ (CLK_FREQ_HZ),
        .BAUD_RATE   (BAUD_RATE)
    ) GSM (
        .clk            (clk),
        .vote_done      (vote_done),
        .duplicate_vote (duplicate_vote),
        .tx             (tx)
    );

    assign led_debug = vote_done;
endmodule
