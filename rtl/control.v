module control (
    input [6:0] opcode,
    output pc_sel,
    output alusrc
);
        assign pc_sel = (opcode == 7'b1100011) ? 1'b1 : 
                        (opcode == 7'b1101111) ? 1'b1 :
                        (opcode == 7'b1100111) ? 1'b1 : 1'b0;
        assign alusrc = (opcode == 7'b0000011) ? 1'b1 : 
                        (opcode == 7'b0010011) ? 1'b1 :
                        (opcode == 7'b0100011) ? 1'b1 : 1'b0; 
endmodule