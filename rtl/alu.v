module alu (
    input [32-1:0] a,
    input [32-1:0] b,
    input [2:0] f3,
    input [1:0] f7,
    output reg [32-1:0] result
);

    wire signed [17:0] a_low = $signed(a[17:0]);
    wire signed [13:0] a_high = $signed(a[31:18]);
    wire signed [17:0] b_low = $signed(b[17:0]);
    wire signed [13:0] b_high = $signed(b[31:18]);


    wire [35:0] pp0 = a_low * b_low;     
    wire [35:0] pp1 = a_high * b_low;    
    wire [35:0] pp2 = a_low * b_high;    
    wire [35:0] pp3 = a_high * b_high;   

    always @(*) begin
        case (f3)
            3'b000:
                if (f7 == 2'b00) begin
                    result = a + b;
                end else if (f7 == 2'b10) begin
                    result = a - b;
                end else if (f7 == 2'b01) begin
                    result = (pp0 + (pp1 << 18) + (pp2 << 18))[31:0];
                end
            3'b001:
                if (f7 == 2'b00) 
                    result = a << b[4:0];
                else if (f7 == 2'b01) 
                    result = (pp0 + (pp1 << 18) + (pp2 << 18) + (pp3 << 36))[63:32];
            3'b011:
                result = (a < b) ? 1 : 0;
            3'b010:
                result = ($signed(a) < $signed(b)) ? 1 : 0;
            3'b100:
                result = a ^ b;
            3'b101:
                if (f7 == 1'b0) begin
                    result = a >> b[4:0];
                end else begin
                    result = $signed(a) >>> b[4:0];
                end
            3'b110:
                result = a | b;
            3'b111:
                result = a & b;
            default:
        endcase
    end
endmodule