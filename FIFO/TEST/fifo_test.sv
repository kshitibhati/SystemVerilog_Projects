import fifo_pkg::*;
 class fifo_test;
 
  fifo_env env_h;
  
  //testcases
  odd_test sxtn;
   even_test bxtn;
  
    //interface
  virtual fifo_if.WDR_MP  wd_if;
  virtual fifo_if.RDR_MP  rd_if;
  virtual fifo_if.WMON_MP wm_if;
  virtual fifo_if.RMON_MP rm_if;
   
   
  function new (virtual fifo_if.WDR_MP  wd_if,
                virtual fifo_if.RDR_MP  rd_if,
                virtual fifo_if.WMON_MP wm_if,
                virtual fifo_if.RMON_MP rm_if);
	this.wd_if = wd_if;
	this.rd_if = rd_if;
	this.wm_if = wm_if;
	this.rm_if = rm_if;
  endfunction
  
  
  task build_and_start();
    env_h = new(wd_if,rd_if,wm_if,rm_if);
	env_h.build();
  
  
	if ($test$plusargs("ODD_TEST")) begin
	
	  sxtn = new();
	  env_h.gen_h.trans_h = sxtn;
	end
    if ($test$plusargs("EVEN_TEST")) begin
	  bxtn = new();
	  env_h.gen_h.trans_h = bxtn;
	end
	env_h.start();
  endtask

  
endclass