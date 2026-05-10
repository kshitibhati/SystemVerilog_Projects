
class fifo_wd;

 fifo_trans trans_h;
   
 //mailbox
  mailbox #(fifo_trans) gen_wd;  

 //interface
 virtual fifo_if.WDR_MP vif;


 function new (mailbox #(fifo_trans) gen_wd, 
               virtual fifo_if.WDR_MP vif);
	this.gen_wd = gen_wd;
	this.vif = vif;
 endfunction
 
 task start(); 
   forever begin
     gen_wd.get(trans_h);
	 send_to_dut();
    end
 endtask
 
 task send_to_dut();
 @(vif.wdr_cb);
  // if(trans_h.wr_enb)
   begin
   vif.wdr_cb.wr_enb <= trans_h.wr_enb;
   vif.wdr_cb.wr_addr <= trans_h.wr_addr;
   $display("wr_addr=%d",trans_h.wr_addr);
   vif.wdr_cb.wr_data <= trans_h.wr_data;
   $display("wr_data=%d",trans_h.wr_data);
   //@(vif.WDR_MP.clk);
   end
   
   
   //vif.wdr_cb.wr_enb <= trans_h.wr_enb;
   
 endtask
 
endclass