module top(
    input [0:0]sw, // w
    output [9:0] led, // see IO table
    input btnC, // clk
    input btnU // reset
);
   
    // Hook up binary and one-hot state machines
    wire pol, clk, rst;
    wire [4:0]ohstate;
    wire [2:0]bstate;
    wire ohz, bz;

    assign pol = sw[0];
    assign clk = btnC;
    assign rst = btnU;

    onehot trima(
    .w(pol),
    .clk(clk),
    .reset(rst),
    .z(ohz),
    .state(ohstate[4:0])
);

    binary nusaiba(
    .w(pol),
    .clk(clk),
    .reset(rst),
    .z(bz),
    .state(bstate[2:0])
);

    assign led[0] = ohz;
    assign led[1] = bz;
    assign led[2] = ohstate[0]; 
    assign led[3] = ohstate[1];
    assign led[4] = ohstate[2]; 
    assign led[5] = ohstate[3]; 
    assign led[6] = ohstate[4]; 
    assign led[9:7] = bstate;
    
endmodule
