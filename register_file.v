// Register File
module register_file(
    input clk,
    input reset,
    input reg_wen,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] write_data,
    output [31:0] data_a,
    output [31:0] data_b
);
    reg [31:0] registers [0:31];
    integer i;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'b0;
        end else if (reg_wen && rd != 0) begin
            registers[rd] <= write_data;
        end
    end

    assign data_a = (rs1 == 0) ? 32'b0 : registers[rs1];
    assign data_b = (rs2 == 0) ? 32'b0 : registers[rs2];
endmodule
