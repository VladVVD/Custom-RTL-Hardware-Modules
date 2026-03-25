module sqrt (
    input  logic clk_i,
    input  logic rst_i,
    input  logic start_i,
    input  logic [31:0] a_i,

    output logic valid_o,
    output logic busy_o,
    output logic [31:0] result_o

);

    typedef enum logic [1:0] {INIT, COMP_D, SQRT} state_t;
    state_t state_p, state_n;

    logic [31:0] x_p, x_n;
    logic [31:0] r_p, r_n;
    logic [31:0] d_p, d_n;

    logic valid_p, valid_n;
    logic busy_p, busy_n;
    logic [31:0] result_p, result_n;

    always_ff @(posedge clk_i or posedge rst_i) begin
        if (rst_i) begin
            state_p <= INIT;
            valid_p <= 1'b0;
            busy_p <= 1'b0;
            result_p <= '0;
            x_p <= '0;
            r_p <= '0;
            d_p <= '0;
        end else begin
            state_p <= state_n;
            valid_p <= valid_n;
            busy_p <= busy_n;
            result_p <= result_n;
            x_p <= x_n;
            r_p <= r_n;
            d_p <= d_n;
        end
    end

    always_comb begin
        state_n = state_p;
        valid_n = valid_p;
        busy_n = busy_p;
        result_n = result_p;
        x_n = x_p;
        r_n = r_p;
        d_n = d_p;
        case (state_p)
            INIT: begin
                valid_n = 1'b0;
                if (start_i) begin
                    x_n = a_i;
                    r_n = '0;
                    d_n = (1 << 30);
                    busy_n = 1'b1;
                    state_n = COMP_D;
                end else begin
                    busy_n = 1'b0;
                end
            end
            COMP_D: begin
                if (d_n > x_p) begin
                    d_n = d_p >> 2;
                end else begin
                    state_n = SQRT;
                end
            end
            SQRT: begin
                if (d_p != '0) begin
                    if (x_p >= (r_p + d_p)) begin
                        x_n = x_p - (r_p + d_p);
                        r_n = (r_p >> 1) + d_p;
                    end else begin
                        r_n = (r_p >> 1);
                    end
                    d_n = d_p >> 2;
                end else begin
                    result_n = r_p;
                    valid_n = 1'b1;
                    busy_n = 1'b0;
                    state_n = INIT;
                end
            end

            default: 
                state_n = INIT;
            end
        endcase
    end

    assign valid_o  = valid_p;
    assign busy_o   = busy_p;
    assign result_o = result_p;

endmodule
