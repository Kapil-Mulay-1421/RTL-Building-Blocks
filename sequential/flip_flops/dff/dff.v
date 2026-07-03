module dff(q, qbar, d, clr, pre, clk);
    input d, clr, pre, clk;
    output q, qbar;
    reg q;

    assign qbar = ~q;

    always @(posedge clk or negedge clr or negedge pre)
        begin
            if(clr===1'b0)
                q <= 1'b0;
            else if(pre===1'b0)
                q <= 1'b1;
            else 
                q <= d;
        end
endmodule