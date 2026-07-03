module reg_bank_tb;
    reg write, rst, clk;
    wire [31:0] rdData1, rdData2;
    reg [31:0] wrData;
    integer i, j; 
    reg [4:0] sr1, sr2, dr; // read and write pointers

    reg_bank RB(rdData1, rdData2, wrData, sr1, sr2, dr, write, rst, clk);

    initial
        begin
            write=0;rst=0;clk=0;wrData=0;
            #1 rst=1; write=0;
            #5 rst=0;
        end

    always #5 clk=~clk;

    initial
        begin
            #12;
            for(i=0;i<32;i=i+1)
                begin
                    wrData=10*i;
                    dr=i;
                    #1 write=1;
                    #6 write=0;
                    #3;                    
                end

        end

    initial
        begin
            #20
            for(j=0;j<32;j=j+2)
                begin
                    #20;
                    sr1=j;sr2=j+1;
                    $display($time, " source_1: %2d, data_1: %6d, source_2: %2d, data_2: %6d", sr1, rdData1, sr2, rdData2);
                end
        end
    
    initial #500 $finish;
endmodule