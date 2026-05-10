
class ram_rm;

  ram_trans trans_h;
  
  mailbox #(ram_trans) rm_rf;
  mailbox #(ram_trans) rm_sb;
  
  virtual ram_if.RMON_MP vif;
  
   function new (mailbox #(ram_trans) rm_rf, 
                 mailbox #(ram_trans) rm_sb, 
                 virtual ram_if.RMON_MP vif);
	this.rm_rf = rm_rf;
	this.rm_sb = rm_sb;
	this.vif = vif;
 endfunction
 
 task start();
  forever begin
   monitor();
   rm_rf.put(trans_h);
   rm_sb.put(trans_h);
  end
 endtask
 
 
 task monitor();
 begin
 @(vif.rmon_cb);
   trans_h=new();
   trans_h.rd_addr = vif.rmon_cb.rd_addr;
   trans_h.rd_data = vif.rmon_cb.rd_data;
   trans_h.rd_enb = vif.rmon_cb.rd_enb;
   end
 endtask
 
endclass