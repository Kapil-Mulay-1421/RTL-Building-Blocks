// I've implemented this T flip flop as a user-defined primitive (UDP)

primitive tff(q, t, clk, rst);
    input t, clk, rst;
    output q;
    reg q;

    initial 
        q = 0;

    table
    //  t       clk     rst     : q  : q_next
        ?       ?       1       : ?  : 0;      // reset
        0       (01)    0       : ?  : -;      // T=0, rising clk: hold
        1       (01)    0       : 0  : 1;      // T=1, rising clk: toggle
        1       (01)    0       : 1  : 0;      // T=1, rising clk: toggle
        ?       (?0)    0       : ?  : -;      // falling clk: ignore
        *       ?       0       : ?  : -;      // any change on t: ignore
        ?       ?       (?0)    : ?  : -;      // rst falling edge: ignore
    endtable
endprimitive