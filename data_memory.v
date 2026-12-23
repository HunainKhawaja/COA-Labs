// Data Memory
module data_memory(
    input clk,
    input mem_rw,
    input [2:0] funct3,
    input [31:0] addr,
    input [31:0] write_data,
    output reg [31:0] read_data
);
    reg [31:0] mem [0:1023];
    reg [31:0] shifted_data;
    integer i;

    initial begin
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 32'b0;
    end

    always @(posedge clk) begin
        if (mem_rw && addr[31:12] == 0) begin
            case (funct3)
                3'b000: mem[addr[11:2]] <=
                    (mem[addr[11:2]] & ~(32'h000000FF << (addr[1:0] * 8))) |
                    ((write_data & 32'h000000FF) << (addr[1:0] * 8));
                3'b001: mem[addr[11:2]] <=
                    (mem[addr[11:2]] & ~(32'h0000FFFF << (addr[1:0] * 8))) |
                    ((write_data & 32'h0000FFFF) << (addr[1:0] * 8));
                3'b010: mem[addr[11:2]] <= write_data;
            endcase
        end
    end

    always @(*) begin
        shifted_data = 32'b0;
        read_data = 32'b0;
        if (addr[31:12] == 0) begin
            shifted_data = mem[addr[11:2]] >> (addr[1:0] * 8);
            case (funct3)
                3'b000: read_data = {{24{shifted_data[7]}}, shifted_data[7:0]};
                3'b001: read_data = {{16{shifted_data[15]}}, shifted_data[15:0]};
                3'b010: read_data = mem[addr[11:2]];
                3'b100: read_data = {24'b0, shifted_data[7:0]};
                3'b101: read_data = {16'b0, shifted_data[15:0]};
                default: read_data = 32'b0;
            endcase
        end
    end
endmodule
