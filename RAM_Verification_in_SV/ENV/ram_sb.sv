
 class ram_sb;
 
  ram_trans trans_h1, trans_h2;
  
  //mailbox
   mailbox #(ram_trans) rf_sb;
   mailbox #(ram_trans) rm_sb;
   
   function new (mailbox #(ram_trans) rf_sb,
                 mailbox #(ram_trans) rm_sb);
	this.rf_sb = rf_sb;
	this.rm_sb = rm_sb;
   endfunction
   
   task start();

    forever begin
	  rf_sb.get(trans_h1);
	  rm_sb.get(trans_h2);
	  check_data();
	end
   endtask
   
   task check_data(); 
   begin
       if (trans_h2.rd_data !== 0 && trans_h2.rd_data !== 8'dx) begin
      if (trans_h2.rd_data !== trans_h2.temp_data)
	      $display(" DATA MISMATCH ! RD_data = %d : %d = temp_data",trans_h2.rd_data,trans_h2.temp_data);
	  else
          $display(" SUCCESS ! RD_data = %d : %d = temp_data",trans_h2.rd_data,trans_h2.temp_data);
   end

   end
   endtask
   
  endclass
	  