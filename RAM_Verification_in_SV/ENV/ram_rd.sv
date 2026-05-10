
class ram_rd;

 ram_trans trans_h;
 
 //mailbox
  mailbox #(ram_trans) gen_rd;

 //interface
 virtual ram_if.RDR_MP vif;


 function new (mailbox #(ram_trans) gen_rd, 
               virtual ram_if.RDR_MP vif);
	this.gen_rd = gen_rd;
	this.vif = vif;
 endfunction
 
 task start();
   forever begin
     gen_rd.get(trans_h);
	 send_to_dut();
    end
 endtask
 
 task send_to_dut();begin
   //vif.rdr_cb.rd_enb <= trans_h.rd_enb;
   @(vif.rdr_cb); 
vif.rdr_cb.rd_enb <= trans_h.rd_enb;
vif.rdr_cb.rd_addr <= trans_h.rd_addr;
end
 endtask
 
endclass