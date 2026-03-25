module gcd (
    input  logic        clk_i,
    input  logic        rst_i,
    input  logic        start_i,
    input  logic [31:0] a_i,
    input  logic [31:0] b_i,
    output logic        busy_o,
    output logic        valid_o,
    output logic [31:0] result_o
);

typedef enum logic [3:0] {INIT, CHECK_ZERO, CHECK_EVEN, MAKE_A_ODD, MAKE_B_ODD, SWAP, SUBSTRACT, CHECK_B, RESULT, DONE} state_t;
state_t state_p, state_n;

logic [31:0] a_p, a_n;
logic [31:0] b_p, b_n;
logic [31:0] k_p, k_n;
logic [31:0] result_p, result_n;
logic busy_p, busy_n;
logic valid_p, valid_n;

always_ff @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
        state_p <= INIT;
        a_p <= 32'd0;
        b_p <= 32'd0;
        k_p <= 32'd0;
        result_p <= 32'd0;
        busy_p <= 1'b0;
        valid_p <= 1'b0;
    end else begin
        state_p <= state_n;
        a_p <= a_n;
        b_p <= b_n;
        k_p <= k_n;
        result_p <= result_n;
        busy_p <= busy_n;
        valid_p <= valid_n;
    end
end

always_comb begin
    state_n = state_p;
    a_n = a_p;
    b_n = b_p;
    k_n = k_p;
    result_n = result_p;
    busy_n = busy_p;
    valid_n = valid_p;

    case (state_p)
        INIT: begin
            valid_n = 1'b0;
            if (start_i) begin
                a_n = a_i;
                b_n = b_i;
                k_n = 32'd0;
                busy_n = 1'b1;
                state_n = CHECK_ZERO;
            end else begin
                busy_n = 1'b0;
            end
        end

        CHECK_ZERO: begin
            if (a_p == 32'd0) begin
                result_n = b_p;
                state_n = DONE;
            end else if (b_p == 32'd0) begin
                result_n = a_p;
                state_n = DONE;
            end else begin
                state_n = CHECK_EVEN;
            end
        end

        CHECK_EVEN: begin
            if (((a_p | b_p) & 32'd1) == 32'd0) begin
                a_n = a_p >> 1;
                b_n = b_p >> 1;
                k_n = k_p + 32'd1;
                state_n = CHECK_EVEN;
            end else begin
                state_n = MAKE_A_ODD;
            end
        end

        MAKE_A_ODD: begin
            if ((a_p & 32'd1) == 32'd0) begin
                a_n = a_p >> 1;
                state_n = MAKE_A_ODD;
            end else begin
                state_n = MAKE_B_ODD;
            end
        end

        MAKE_B_ODD: begin
            if ((b_p & 32'd1) == 32'd0) begin
                b_n = b_p >> 1;
                state_n = MAKE_B_ODD;
            end else begin
                state_n = SWAP;
            end
        end

        SWAP: begin
            if (a_p > b_p) begin
                a_n = b_p;
                b_n = a_p;
            end
            state_n = SUBSTRACT;
        end

        SUBSTRACT: begin
            b_n = b_p - a_p;
            state_n = CHECK_B;
        end

        CHECK_B: begin
            if (b_p == 32'd0) begin
                state_n = RESULT;
            end else begin
                state_n = MAKE_B_ODD;
            end
        end
        
        RESULT: begin
            result_n = a_p << k_p;
            state_n = DONE;
        end

        DONE: begin
            busy_n = 1'b0;
            valid_n = 1'b1;
            state_n = INIT;
        end

        default: begin
            state_n = INIT;
        end
    endcase
end

assign busy_o = busy_p;
assign valid_o = valid_p;
assign result_o = result_p;

endmodule
