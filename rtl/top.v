module top(
    input clk,
    input rst,
    input [31:0] instr,
    input [31:0] data_in,
    output [31:0] instr_addr,
    output [31:0] data_addr,
    output [31:0] data_out
);
    
    wire [6:0] opcode;
    wire [4:0] rd;
    wire [2:0] funct3;
    wire [4:0] rs1;
    wire [4:0] rs2; 
    wire [6:0] funct7;
    wire [31:0] imm_i;
    wire [31:0] imm_s;
    wire [31:0] imm_b;
    wire [31:0] imm_u;
    wire [31:0] imm_j;

    insdec id1 (
        .instr(instr),
        .opcode(opcode),
        .rd(rd),
        .funct3(funct3),
        .rs1(rs1),
        .rs2(rs2),
        .funct7(funct7),
        .imm_i(imm_i),
        .imm_s(imm_s),
        .imm_b(imm_b),
        .imm_u(imm_u),
        .imm_j(imm_j)
    );

    wire pc_sel;
    wire alusrc;

    control ctrl1 (
        .opcode(opcode),
        .pc_sel(pc_sel),
        .alusrc(alusrc)
    );

    wire imm_pc = (opcode == 7'b1101111) ? imm_j :
                  (opcode == 7'b1100011) ? imm_b : 32'b0;

    pc pc1(
        .clk(clk),
        .rst(rst),
        .pc_sel(pc_sel),
        .imm(imm_pc),
        .pc(instr_addr)
    );

    wire [31:0] rs1;
    wire [31:0] rs2;
    wire [31:0] rd;
    wire [31:0] result;

    alu alu1 (
        .a(rs1),
        .b(alusrc ? imm_i : rs2),
        .f3(funct3),
        .f7({funct7[5], funct7[1]}),
        .result(result)
    );

    regfile rf1 (
        .clk(clk),
        .rst(rst),
        .we(1'b1),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .wd(result),
        .rd1(rs1),
        .rd2(rs2)
    );

    assign data_addr = (opcode == 7'b0000011 || opcode == 7'b0100011) ? result : 32'b0;
    assign data_out = (opcode == 7'b0100011) ? rs2 : 32'b0;
                        
endmodule