// Instruction Memory
module instruction_memory(
    input [31:0] pc,
    output [31:0] instruction
);
    reg [31:0] memory [0:1023];

    initial begin
        $readmemh("program.hex", memory);
    end

    assign instruction = (pc[31:12] == 0 && pc[1:0] == 0)
                       ? memory[pc[11:2]] : 32'h00000013;
endmodule
