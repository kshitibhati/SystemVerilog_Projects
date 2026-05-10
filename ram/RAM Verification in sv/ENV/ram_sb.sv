/* Receives data items from monitors and compares them with expected values.
-> Expected values can be either golden reference values or generated from the reference model.
-> The scoreboard receives the a transaction from the driver and performs the same task on the
model. For the given memory DUT an associative array is used as model. The scoreboard also
receives the output from the DUT and compares them with the expected output. */
//----------------------------------------------------------------------------------------------//

 class ram_sb;
 
  ram_trans trans_h1, trans_h2, trans_h3;
  
//-----//mailbox//---------------------------------------------------------//
   mailbox #(ram_trans) rf_sb;
   mailbox #(ram_trans) rm_sb;
   mailbox #(ram_trans) wm_sb;

//-----//covergroup//-----------------------------------------------------//   
   covergroup ram_cvg;
   c1: coverpoint trans_h3.wr_enb  {bins b1={1};}
   c2: coverpoint trans_h3.wr_data {bins b2= {[2:200], 230};}
   c3: coverpoint trans_h3.wr_addr {bins b3= {[0:15]};}
   c4: coverpoint trans_h2.rd_enb  {bins b4={1};}
   c5: coverpoint trans_h2.rd_data {bins b5={[2:200],230};}
   c6: coverpoint trans_h2.rd_addr {bins b6= {[0:15]};}
   endgroup:ram_cvg

//-----------------------------------------------------------------------//   
   function new (mailbox #(ram_trans) rf_sb,
                 mailbox #(ram_trans) rm_sb,
				 mailbox #(ram_trans) wm_sb);
	this.rf_sb = rf_sb;
	this.rm_sb = rm_sb;
	this.wm_sb = wm_sb;
	ram_cvg = new();
   endfunction
   
//---------------------------------------------------------------------//   
   task start();
    forever begin
	  rf_sb.get(trans_h1);
	  rm_sb.get(trans_h2);
	  wm_sb.get(trans_h3);
	  check_data();
	  ram_cvg.sample();
	end
   endtask

//-------------------------------------------------------------------//   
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
	  