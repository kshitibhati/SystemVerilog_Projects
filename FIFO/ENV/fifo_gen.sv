
class fifo_gen;

  fifo_trans trans_h,trans_h1;
  
  //mailbox
  mailbox #(fifo_trans) gen_wd;
  mailbox #(fifo_trans) gen_rd;
  
  function new (mailbox #(fifo_trans) gen_wd,
                mailbox #(fifo_trans) gen_rd);
	this.gen_wd = gen_wd;
	this.gen_rd = gen_rd;
	trans_h=new(); 
  endfunction
  
  
  task start();
    repeat(30) begin
	   //trans_h = new();//should be inside the loop // object assighment 
	   assert(trans_h.randomize());
	   trans_h1 = new trans_h; // for testcases shallow copy we have to create
	   gen_wd.put(trans_h1); 
	   gen_rd.put(trans_h1);
	   
	end
 endtask
	   
endclass