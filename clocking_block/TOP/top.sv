module top ();
parameter cycle = 10;
bit clk;

dff_if d_if (clk);
dff DUT (d_if);
dff_drv DRV (d_if.DRV_MP); 

test TEST ();

always
#5 clk = ~clk;

endmodule
