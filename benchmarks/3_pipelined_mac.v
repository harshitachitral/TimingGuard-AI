module pipelined_mac (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] a, b,
    output reg  [31:0] acc
);
    // Registered multiplier stage closes timing at high clock frequencies
    reg [31:0] prod_reg;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prod_reg <= 32'd0;
            acc      <= 32'd0;
        end else begin
            prod_reg <= a * b;
            acc      <= prod_reg + acc;
        end
    end
endmodule
