// Control Unit
module control_unit(
    input [31:0] instruction,
    input br_eq,
    input br_lt,
    output reg pc_sel,
    output reg [2:0] imm_sel,
    output reg reg_wen,
    output reg br_un,
    output reg a_sel,
    output reg b_sel,
    output reg [3:0] alu_sel,
    output reg mem_rw,
    output reg [1:0] wb_sel
);
    wire [6:0] opcode = instruction[6:0];
    wire [2:0] funct3 = instruction[14:12];
    wire bit30 = instruction[30];

    always @(*) begin
        pc_sel = 0;
        imm_sel = 3'b000;
        reg_wen = 0;
        br_un = 0;
        a_sel = 0;
        b_sel = 0;
        alu_sel = 4'b0000;
        mem_rw = 0;
        wb_sel = 2'b01;

        case (opcode)
            7'b0110011, 7'b0010011: begin
                reg_wen = 1;
                b_sel = (opcode == 7'b0010011);
                case (funct3)
                    3'b000: alu_sel = (opcode == 7'b0110011 && bit30) ? 4'b0001 : 4'b0000;
                    3'b001: alu_sel = 4'b0010;
                    3'b010: alu_sel = 4'b0011;
                    3'b011: alu_sel = 4'b0100;
                    3'b100: alu_sel = 4'b0101;
                    3'b101: alu_sel = bit30 ? 4'b0111 : 4'b0110;
                    3'b110: alu_sel = 4'b1000;
                    3'b111: alu_sel = 4'b1001;
                endcase
            end
            7'b0000011: begin
                reg_wen = 1;
                imm_sel = 3'b000;
                b_sel = 1;
                wb_sel = 2'b00;
            end
            7'b0100011: begin
                imm_sel = 3'b001;
                b_sel = 1;
                mem_rw = 1;
            end
            7'b1100011: begin
                imm_sel = 3'b010;
                a_sel = 1;
                b_sel = 1;
                br_un = (funct3 == 3'b110 || funct3 == 3'b111);
                case (funct3)
                    3'b000: pc_sel = br_eq;
                    3'b001: pc_sel = !br_eq;
                    3'b100: pc_sel = br_lt;
                    3'b101: pc_sel = !br_lt;
                    3'b110: pc_sel = br_lt;
                    3'b111: pc_sel = !br_lt;
                endcase
            end
            7'b1101111: begin
                pc_sel = 1;
                imm_sel = 3'b100;
                reg_wen = 1;
                a_sel = 1;
                b_sel = 1;
                wb_sel = 2'b10;
            end
            7'b1100111: begin
                pc_sel = 1;
                imm_sel = 3'b000;
                reg_wen = 1;
                b_sel = 1;
                wb_sel = 2'b10;
            end
            7'b0110111: begin
                imm_sel = 3'b011;
                reg_wen = 1;
                b_sel = 1;
                alu_sel = 4'b1010;
            end
            7'b0010111: begin
                imm_sel = 3'b011;
                reg_wen = 1;
                a_sel = 1;
                b_sel = 1;
            end
        endcase
    end
endmodule
