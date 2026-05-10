module dff_drv (dff_if.DRV_MP drv_if);
task reset (); 
@(drv_if.drv_cb); 
drv_if.drv_cb.rstn <= 1'b0; 
repeat(2)@(drv_if.drv_cb);
drv_if.drv_cb.rstn <= 1'b1;
endtask

task drive (input i); 
@(drv_if.drv_cb); 
drv_if.drv_cb.d <= i;
endtask 
endmodule
