module mux_8bit_4to1 (
    input logic [7:0] a,
    input logic [7:0] b,
    input logic [7:0] c,
    input logic [7:0] d,
    input logic [1:0] sel,
    output logic [7:0] out
);

    always_comb begin
        if (sel == 2'b00)
            out = a;
        else if (sel == 2'b01)
            out = b;
        else if (sel == 2'b10)
            out = c;
        else if (sel == 2'b11)
            out = d;
        else
            out = 8'b0;
    end

endmodule