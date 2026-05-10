
class fifo_rm;

  fifo_trans trans_h;
  
  mailbox #(fifo_trans) rm_rf;
  mailbox #(fifo_trans) rm_sb;
  
  virtual fifo_if.RMON_MP vif;
  
   function new (mailbox #(fifo_trans) rm_rf, 
                 mailbox #(fifo_trans) rm_sb, 
                 virtual fifo_if.RMON_MP vif);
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
   //create trans_h
   @(vif.rmon_cb);
   trans_h=new();
   //trans_h.rd_addr = vif.rmon_cb.rd_addr
  
   trans_h.rd_enb = vif.rmon_cb.rd_enb;
   trans_h.rd_data = vif.rmon_cb.rd_data;//but in monitor it collects data so we need to do it here but not in driver 
   //trans_h.full = vif.rmon_cb.full;
  // trans_h.empty = vif.rmon_cb.empty;
   end
   //trans_h.rd_addr = vif.wmon_cb.rd_addr;
   //rm_rf.put(trans_h);
 endtask
 
endclass