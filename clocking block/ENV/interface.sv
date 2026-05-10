interface dff_if (input clk);
bit rstn; 
logic d,q;

clocking drv_cb@(posedge clk); 
default input #1 output #1; 
output rstn,d;
input	q;
endclocking

modport DRV_MP (clocking drv_cb);

modport DUT (input clk,rstn,d,output q);

endinterface
