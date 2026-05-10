
class ram_rf;

  ram_trans trans_h1,trans_h2; 
	
  
  //mailbox
   mailbox #(ram_trans) wm_rf;
   mailbox #(ram_trans) rm_rf;
   mailbox #(ram_trans) rf_sb;
   
   bit [7:0] rm [0:15];
   
   
   function new (mailbox #(ram_trans) wm_rf,
                 mailbox #(ram_trans) rm_rf,
                 mailbox #(ram_trans) rf_sb);
	this.wm_rf = wm_rf;
	this.rm_rf = rm_rf;
	this.rf_sb = rf_sb;
  endfunction
  
  
  task start();
   forever begin
    wm_rf.get(trans_h1);
	rm_rf.get(trans_h2);
	ref_model();
	rf_sb.put(trans_h2);
	
   end
  endtask  
    
  task ref_model();
 // forever
  begin
  
  if(trans_h2.rd_enb)
  trans_h2.temp_data = rm[trans_h2.rd_addr];
  if(trans_h1.wr_enb)
  rm[trans_h1.wr_addr]= trans_h1.wr_data;
  end
  endtask
  
endclass
	