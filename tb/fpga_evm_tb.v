`timescale 1ns/1ps

module fpga_evm_tb;
    reg        clk = 1'b0;
    reg        vote_enable = 1'b0;
    reg        reset = 1'b1;
    reg  [2:0] candidate_btn = 3'b000;
    wire [7:0] Seven_Seg;
    wire [3:0] digit;
    wire       tx;
    wire       led_debug;

    fpgaevm #(
        .CLK_FREQ_HZ (1_000_000),
        .BAUD_RATE   (100_000)
    ) dut (
        .clk           (clk),
        .vote_enable   (vote_enable),
        .reset         (reset),
        .candidate_btn (candidate_btn),
        .Seven_Seg     (Seven_Seg),
        .digit         (digit),
        .tx            (tx),
        .led_debug     (led_debug)
    );

    always #5 clk = ~clk;

    initial begin
        #30 reset = 1'b0;

        // Voter 1 authorized -> casts vote for candidate 1
        #10 vote_enable = 1'b1;
        #10 candidate_btn = 3'b001;
        #10 candidate_btn = 3'b000;

        // Attempt duplicate vote in same window -> blocked
        #10 candidate_btn = 3'b010;
        #10 candidate_btn = 3'b000;
        #10 vote_enable = 1'b0;

        // Voter 2 authorized -> invalid simultaneous press ignored, then valid vote for candidate 3
        #20 vote_enable = 1'b1;
        #10 candidate_btn = 3'b011;
        #10 candidate_btn = 3'b100;
        #10 candidate_btn = 3'b000;
        #10 vote_enable = 1'b0;

        #150 $finish;
    end
endmodule
