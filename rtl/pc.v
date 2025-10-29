module pc(
    input clk,
    input rst, 
    input pc_sel,
    input [31:0] imm,
    output reg [31:0] pc
);
    always@(posedge clk) begin
        if(rst) begin
            pc <= 32'b0;
        end else begin
            if(pc_sel) begin
                pc <= pc + imm;
            end else begin
                pc <= pc + 4;
            end
        end
    end
endmodule