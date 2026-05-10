//Generates the stimulus (create and randomize the transaction class) and send it to Driver.               \\
//gives a data to driver by using trans property                                                           \\
//---------------------------------------------------------------------------------------------------------\\
class ram_gen;

  ram_trans trans_h,trans_h1;
  
  //mailbox
  mailbox #(ram_trans) gen_wd;
  mailbox #(ram_trans) gen_rd;
//----------------------------------------------------------\\  
  function new (mailbox #(ram_trans) gen_wd,
                mailbox #(ram_trans) gen_rd);
	this.gen_wd = gen_wd;
	this.gen_rd = gen_rd;
  endfunction
//----------------------------------------------------------\\  
   task start();
   
    repeat(30) begin
	   trans_h = new();
	   assert(trans_h.randomize());
	   //trans_h1 = new trans_h;
	   gen_wd.put(trans_h);
	   gen_rd.put(trans_h);
	   
	end
 endtask
//---------------------------------------------------------\\   
endclass