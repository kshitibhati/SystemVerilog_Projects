
 class fifo_env;
 
   fifo_gen gen_h;
   fifo_wd  wd_h;
   fifo_rd  rd_h;
   fifo_wm  wm_h;
   fifo_rm  rm_h;
   fifo_rf  rf_h;
   fifo_sb  sb_h;
   
   //mailbox
   mailbox #(fifo_trans) gen_wd=new();
   mailbox #(fifo_trans) gen_rd=new();
   mailbox #(fifo_trans) wm_rf=new();
   mailbox #(fifo_trans) rm_rf=new();
   mailbox #(fifo_trans) rf_sb=new();
   mailbox #(fifo_trans) rm_sb=new();
   mailbox #(fifo_trans) wm_sb=new();
   
  //interface
  virtual fifo_if.WDR_MP  wd_if;
  virtual fifo_if.RDR_MP  rd_if;
  virtual fifo_if.WMON_MP wm_if;
  virtual fifo_if.RMON_MP rm_if;
  
   
   
  function new (virtual fifo_if.WDR_MP  wd_if,
                virtual fifo_if.RDR_MP  rd_if,
                virtual fifo_if.WMON_MP wm_if,
                virtual fifo_if.RMON_MP rm_if
				);
	this.wd_if = wd_if;
	this.rd_if = rd_if;
	this.wm_if = wm_if;
	this.rm_if = rm_if;
  endfunction
  
  task build();
    gen_h = new(gen_wd,gen_rd);
	wd_h  = new(gen_wd,wd_if);
	rd_h  = new(gen_rd,rd_if);
	wm_h  = new(wm_rf,wm_sb,wm_if);
	rm_h  = new(rm_rf,rm_sb,rm_if);
	rf_h  = new(wm_rf,rm_rf,rf_sb);
	sb_h  = new(rf_sb,rm_sb,wm_sb);
  endtask
  
  task start();
    fork 
	 gen_h.start();
	 wd_h.start();
	 rd_h.start();
	 wm_h.start();
	 rm_h.start();
	 rf_h.start();
	 sb_h.start();
	join_none
  endtask

endclass  