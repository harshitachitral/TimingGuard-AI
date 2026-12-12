module unbalanced_alu (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [31:0] a, b, c, d,
    output reg  [31:0] out
);
    // Linear 4-operand addition chain (Auto-RTL Rewriter target)
    wire [31:0] sum_chain = a + b + c + d;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) out <= 32'd0;
        else        out <= sum_chain ^ (out >> 1);
    end
endmodule
