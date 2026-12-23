// Integrated Processor Testbench
module tb_cpu;
    reg clk;
    reg reset;
    wire [31:0] pc;
    wire [31:0] instruction;
    integer errors;
    integer cycles;

    rv32_processor dut(clk, reset, pc, instruction);

    always #5 clk = ~clk;

    task check_reg;
        input [4:0] number;
        input [31:0] expected;
        begin
            if (dut.rf.registers[number] !== expected) begin
                $display("FAIL x%0d expected=%h got=%h", number, expected, dut.rf.registers[number]);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        clk = 0;
        reset = 1;
        errors = 0;
        cycles = 0;
        #12 reset = 0;

        repeat (55) begin
            @(negedge clk);
            cycles = cycles + 1;
            $display("Cycle %0d  PC=%h  Instruction=%h  ALU=%h  PCSel=%b  RegWEn=%b  WBSel=%b", cycles, pc, instruction, dut.alu_result, dut.pc_sel, dut.reg_wen, dut.wb_sel);
        end

        check_reg(5'd0, 32'h00000000);
        check_reg(5'd1, 32'h0000000A);
        check_reg(5'd2, 32'h00000014);
        check_reg(5'd3, 32'h0000001E);
        check_reg(5'd4, 32'h0000000A);
        check_reg(5'd5, 32'h0000FF00);
        check_reg(5'd6, 32'h00000002);
        check_reg(5'd7, 32'h12345000);
        check_reg(5'd8, 32'h00001094);
        check_reg(5'd9, 32'h00000000);
        check_reg(5'd10, 32'h000000CC);
        check_reg(5'd11, 32'h000000D8);
        check_reg(5'd12, 32'h000000DC);
        check_reg(5'd13, 32'hFFFFFFF8);
        check_reg(5'd14, 32'hFFFFFFFE);
        check_reg(5'd15, 32'h00000001);
        check_reg(5'd16, 32'h00000000);
        check_reg(5'd17, 32'h00000001);
        check_reg(5'd18, 32'h00000000);
        check_reg(5'd19, 32'h00000009);
        check_reg(5'd20, 32'h0000000B);
        check_reg(5'd21, 32'h00000004);
        check_reg(5'd22, 32'h00000014);
        check_reg(5'd23, 32'h00000005);
        check_reg(5'd24, 32'hFFFFFFFC);
        check_reg(5'd25, 32'h0000001E);
        check_reg(5'd26, 32'h0000000A);
        check_reg(5'd27, 32'h0000000A);
        check_reg(5'd28, 32'hFFFFFFFF);
        check_reg(5'd29, 32'hFFFFFFFF);
        check_reg(5'd30, 32'h000000FF);
        check_reg(5'd31, 32'hFFFFFF00);

        if (dut.dmem.mem[0] !== 32'h0000000A) begin
            $display("FAIL memory[0] expected=0000000A got=%h", dut.dmem.mem[0]);
            errors = errors + 1;
        end
        if (dut.dmem.mem[5] !== 32'hFF000014) begin
            $display("FAIL memory[5] expected=FF000014 got=%h", dut.dmem.mem[5]);
            errors = errors + 1;
        end
        if (pc !== 32'h000000F0) begin
            $display("FAIL final PC expected=000000F0 got=%h", pc);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: CPU, 32 registers, data memory and final PC match.");
        else
            $display("FAIL: %0d checks failed.", errors);
        $finish;
    end
endmodule
