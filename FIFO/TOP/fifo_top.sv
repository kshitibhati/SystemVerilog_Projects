
`include "fifo_test.sv"
module fifo_top();

  bit clk,rst;

  fifo_test test_h;
  //creating instance of interface
  fifo_if inf(clk);
  
  //dut instantiation
   fifo DUT (.clk(clk),
            .rst(inf.rst),
			.wr_enb(inf.wr_enb),
			.wr_data(inf.wr_data),
			.rd_enb(inf.rd_enb),
			.rd_data(inf.rd_data),
			.full(inf.full),
			.empty(inf.empty)
			); 
			 
			
	//clk generation		
  always
   #5 clk = ~clk;
   //creating test instance and passing the interface handl
  
initial begin
inf.rst = 1;
#30 inf.rst = 0;
end
  
  initial begin
   test_h = new(inf,inf,inf,inf);
   test_h.build_and_start();
   #500 $finish;
  end
  
endmodule