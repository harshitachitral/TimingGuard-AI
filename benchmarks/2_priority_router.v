module priority_router (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [7:0]  req,
    input  wire [15:0] d0, d1, d2, d3, d4, d5, d6, d7,
    output reg  [15:0] grant_data
);
    // Deep nested if-else priority chain (Logic depth & fanout bottleneck)
    reg [15:0] mux_out;
    always @(*) begin
        if (req[0])      mux_out = d0;
        else if (req[1]) mux_out = d1;
        else if (req[2]) mux_out = d2;
        else if (req[3]) mux_out = d3;
        else if (req[4]) mux_out = d4;
        else if (req[5]) mux_out = d5;
        else if (req[6]) mux_out = d6;
        else             mux_out = d7;
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) grant_data <= 16'd0;
        else        grant_data <= mux_out + 16'd1;
    end
endmodule
