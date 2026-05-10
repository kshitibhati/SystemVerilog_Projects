/* in static class we can do non- blocking 
in dynamic class we can do blocking*/
class fifo_rf;

  fifo_trans trans_h1,trans_h2; 
	
  
  //mailbox
   mailbox #(fifo_trans) wm_rf;
   mailbox #(fifo_trans) rm_rf;
   mailbox #(fifo_trans) rf_sb;
   
   //bit [7:0] fifo_mem [0:15];
   
   
   int queue[$];
   
   function new (mailbox #(fifo_trans) wm_rf,
                 mailbox #(fifo_trans) rm_rf,
                 mailbox #(fifo_trans) rf_sb);
	this.wm_rf = wm_rf;
	this.rm_rf = rm_rf;
	this.rf_sb = rf_sb;
  endfunction
  
  
  task start();
   forever begin
    wm_rf.get(trans_h1);
	rm_rf.get(trans_h2);
	ref_model();
	rf_sb.put(trans_h2); //we are taking trans_h2 handle for temp_data instead of using third handle like trans_h trans_h2 we are using to put data so...
	
   end
  endtask  
    
  task ref_model();
begin  
 if(trans_h1.wr_enb && !trans_h2.full)
  queue.push_back(trans_h1.wr_data);
  if(trans_h2.rd_enb && !trans_h2.empty && queue.size()!==0)
  trans_h2.temp_data=queue.pop_front();
 
  end
  
 
  endtask
  
endclass
	