// register bank with reset facility
module reg_bank(rdData1, rdData2, wrData, sr1, sr2, dr, write, rst, clk);
    output [31:0] rdData1, rdData2;
    input [31:0] wrData;
    input [4:0] sr1, sr2, dr;
    input write, rst, clk;
    integer i;

    reg [31:0] reg_file [0:31];

    assign rdData1 = reg_file[sr1];
    assign rdData2 = reg_file[sr2];

    always @(posedge clk)
        if(rst) 
            for(i=0;i<32;i=i+1)
                reg_file[i] <= 0;
        else
            if(write) reg_file[dr] <= wrData;
endmodule