
`include "ram_test.sv"
module ram_top();

  bit clk;

  ram_test test_h;
//-----//creating instance of interface//------------------------//
  ram_if inf(clk);
  
//-----//dut instantiation//-------------------------------------//
   ram DUT (.clk(clk),
            .rst(inf.rst),
			.wr_addr(inf.wr_addr),
			.rd_addr(inf.rd_addr),
			.wr_enb(inf.wr_enb),
			.rd_enb(inf.rd_enb),
			.wr_data(inf.wr_data),
			.rd_data(inf.rd_data)
			); 
			 
			
//-----//clk generation//----------------------------------------//		
  always
   #5 clk = ~clk;
   //creating test instance and passing the interface handle
  initial begin
   test_h = new(inf,inf,inf,inf);
   test_h.build_and_start();
   #500 $finish;
  end
  
endmodule