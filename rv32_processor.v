// Complete RV32 Processor
module rv32_processor(
    input clk,
    input reset,
    output [31:0] pc,
    output [31:0] instruction
);
    wire [31:0] pc4;
    wire [31:0] next_pc;
    wire [31:0] data_a, data_b;
    wire [31:0] imm;
    wire [31:0] alu_a, alu_b, alu_result;
    wire [31:0] mem_data, writeback;
    wire br_eq, br_lt, br_un;
    wire pc_sel, reg_wen, a_sel, b_sel, mem_rw;
    wire [2:0] imm_sel;
    wire [3:0] alu_sel;
    wire [1:0] wb_sel;

    assign pc4 = pc + 32'd4;
    assign next_pc = pc_sel ? ((instruction[6:0] == 7'b1100111)
                           ? {alu_result[31:1], 1'b0} : alu_result) : pc4;
    assign alu_a = a_sel ? pc : data_a;
    assign alu_b = b_sel ? imm : data_b;
    assign writeback = (wb_sel == 2'b00) ? mem_data :
                       (wb_sel == 2'b10) ? pc4 : alu_result;

    program_counter pc_unit(clk, reset, next_pc, pc);
    instruction_memory imem(pc, instruction);

    register_file rf(
        clk, reset, reg_wen,
        instruction[19:15], instruction[24:20], instruction[11:7],
        writeback, data_a, data_b
    );

    immediate_generator immgen(instruction, imm_sel, imm);
    branch_comparator bc(data_a, data_b, br_un, br_eq, br_lt);
    alu alu_unit(alu_a, alu_b, alu_sel, alu_result);
    data_memory dmem(clk, mem_rw, instruction[14:12], alu_result, data_b, mem_data);
    control_unit cu(
        instruction, br_eq, br_lt, pc_sel, imm_sel, reg_wen,
        br_un, a_sel, b_sel, alu_sel, mem_rw, wb_sel
    );
endmodule
