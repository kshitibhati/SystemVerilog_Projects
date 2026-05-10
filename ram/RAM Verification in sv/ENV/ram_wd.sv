//Receives the stimulus (transaction) from a generator and drives the packet level data inside the transaction into pin level (to DUT)\\
//Driver and monitor are the actual components that communicates with DUT. Driver is used to                                          \\
//drive the inputs.  
/*  interface declaration for driver to interface here spi_if is a name of my interface then .MASTERDR_MP is a name of modeport
  need for declaring a name of modeport is that through modeport signals are coming in interface and vif is a user defined name */                                                                                                                 
//------------------------------------------------------------------------------------------------------------------------------------//
class ram_wd;

 ram_trans trans_h;
   
//-----//mailbox//-------------------------------------------------------//
  mailbox #(ram_trans) gen_wd;  

//-----//interface//-----------------------------------------------------//
 virtual ram_if.WDR_MP vif; //virtual means we can't Overrid
 
//-----------------------------------------------------------------------//

 function new (mailbox #(ram_trans) gen_wd, 
               virtual ram_if.WDR_MP vif);
	this.gen_wd = gen_wd;
	this.vif = vif;
 endfunction

//---------------------------------------------------------------------// 
 task start();
   forever begin
     gen_wd.get(trans_h);
	 send_to_dut();
    end
 endtask

//----------------------------------------------------------------------// 
 task send_to_dut();
 @(vif.wdr_cb); // delay
  // if(trans_h.wr_enb)
   begin
   vif.wdr_cb.wr_enb  <= trans_h.wr_enb;
   vif.wdr_cb.wr_addr <= trans_h.wr_addr;
   vif.wdr_cb.wr_data <= trans_h.wr_data;
   //$display("wr_data=%d",trans_h.wr_data);
   //@(vif.WDR_MP.clk);
   end
   //vif.wdr_cb.wr_enb <= trans_h.wr_enb;
  endtask
 
endclass