module zero_comparator(data_in, eqz, clk);
    input [15:0] data_in;
    input clk;
    output eqz;

    // always @(posedge clk)
    //     begin
    //         #1
    //         if(data_in==16'b0) 
    //             eqz <= 1;
    //         else
    //             eqz <= 0;
    //     end
    assign eqz = ~|data_in;
endmodule