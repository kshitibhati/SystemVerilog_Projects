import ram_pkg::*;
 class ram_test;
 
  ram_env env_h;
//---------------------------------------------------------//  
  //testcases
   //small_xtn sxtn;
  // big_xtn bxtn;
 
//-----//interface//---------------------------------------//
  virtual ram_if.WDR_MP  wd_if;
  virtual ram_if.RDR_MP  rd_if;
  virtual ram_if.WMON_MP wm_if;
  virtual ram_if.RMON_MP rm_if;
   
//--------------------------------------------------------//   
  function new (virtual ram_if.WDR_MP  wd_if,
                virtual ram_if.RDR_MP  rd_if,
                virtual ram_if.WMON_MP wm_if,
                virtual ram_if.RMON_MP rm_if);
	this.wd_if = wd_if;
	this.rd_if = rd_if;
	this.wm_if = wm_if;
	this.rm_if = rm_if;
  endfunction
  
//-----------------------------------------------------//  
  task build_and_start();
    env_h = new(wd_if,rd_if,wm_if,rm_if);
	env_h.build();
	env_h.start();
  endtask
  
endclass