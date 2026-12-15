module activity_controller (
    input  wire [3:0] activity,
    output wire [3:0] clock_enable
);

    assign clock_enable = activity;

endmodule