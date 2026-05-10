
 class fifo_sb;
 
  fifo_trans trans_h1, trans_h2, trans_h3;
  
  //mailbox
   mailbox #(fifo_trans) rf_sb;
   mailbox #(fifo_trans) rm_sb;
   mailbox #(fifo_trans) wm_sb;
   
   covergroup fifo_cvg;
   c1: coverpoint trans_h3.wr_enb  {bins b1={1};}
   c2: coverpoint trans_h3.wr_data {bins b2= {[2:200], 230};}
   c3: coverpoint trans_h3.wr_addr {bins b3= {[0:15]};}
   c4: coverpoint trans_h2.rd_enb  {bins b4={1};}
   c5: coverpoint trans_h2.rd_data {bins b5={[2:200],230};}
   c6: coverpoint trans_h2.rd_addr {bins b6= {[0:15]};}
   endgroup:fifo_cvg
   
   function new (mailbox #(fifo_trans) rf_sb,
                 mailbox #(fifo_trans) rm_sb,
				 mailbox #(fifo_trans) wm_sb);
	this.rf_sb = rf_sb;
	this.rm_sb = rm_sb;
	this.wm_sb = wm_sb;
	fifo_cvg = new();
   endfunction
   
   
   task start();
    forever begin
	  rf_sb.get(trans_h1);
	  rm_sb.get(trans_h2);
	  wm_sb.get(trans_h3);
	  check_data();
	  fifo_cvg.sample();
	end
   endtask
   
   task check_data();
  
        if (trans_h2.rd_data !== 0 && trans_h2.rd_data !== 8'dx)
		begin
      if (trans_h2.rd_data !== trans_h2.temp_data)
	      $display(" DATA MISMATCH ! RD_data = %d : %d = temp_data",trans_h2.rd_data,trans_h2.temp_data);
	  else
          $display(" SUCCESS ! RD_data = %d : %d = temp_data",trans_h2.rd_data,trans_h2.temp_data);
   end
 
   

   
   endtask
   
  endclass
	  