module clock_gating_cell (
    input  wire clk,
    input  wire enable,
    output wire gated_clk
);

    reg enable_latched;

    // Capture enable when clock is LOW
    always @(*) begin
        if (!clk)
            enable_latched = enable;
    end

    // Generate gated clock
    assign gated_clk = clk & enable_latched;

endmodule