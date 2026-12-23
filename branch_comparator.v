// Branch Comparator
module branch_comparator(
    input [31:0] data_a,
    input [31:0] data_b,
    input br_un,
    output br_eq,
    output br_lt
);
    assign br_eq = (data_a == data_b);
    assign br_lt = br_un ? (data_a < data_b)
                         : ($signed(data_a) < $signed(data_b));
endmodule
