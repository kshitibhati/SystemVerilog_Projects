
`include "ram_test.sv"
module ram_top();

  bit clk;

  ram_test test_h;
  
  ram_if inf(clk);
  
  //dut instattiation
		ram DUT (.clk(clk),
        .rst(inf.rst),
	   .wr_enb(inf.wr_enb),
	   .wr_data(inf.wr_data),
	   .wr_addr(inf.wr_addr),
	   .rd_enb(inf.rd_enb),
	   .rd_data(inf.rd_data),
	   .rd_addr(inf.rd_addr));

			
			
  always
   #5 clk = ~clk;
   
  initial begin
   test_h = new(inf,inf,inf,inf);
   test_h.build_and_start();
   #500 $finish;
  end
  
endmodule