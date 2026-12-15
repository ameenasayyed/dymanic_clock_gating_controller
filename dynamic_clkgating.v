module dynamic_clock_gating_top (

    input wire clk,
    input wire reset_n,
    input wire [3:0] activity,

    output wire [3:0] gated_clk,

    output wire [31:0] gated_count,
    output wire [31:0] normal_count

);

    wire [3:0] clock_enable;

    // Activity controller
    activity_controller AC (
        .activity(activity),
        .clock_enable(clock_enable)
    );

    genvar i;

    generate
        for (i = 0; i < 4; i = i + 1) begin : BLOCKS

            // Clock gating cell
            clock_gating_cell CG (
                .clk(clk),
                .enable(clock_enable[i]),
                .gated_clk(gated_clk[i])
            );

            // Gated register bank
            register_bank RB (
                .clk(gated_clk[i]),
                .reset_n(reset_n),
                .count(gated_count[i*8 +: 8])
            );

            // Normal register bank
            normal_register_bank NRB (
                .clk(clk),
                .reset_n(reset_n),
                .count(normal_count[i*8 +: 8])
            );

        end
    endgenerate

endmodule