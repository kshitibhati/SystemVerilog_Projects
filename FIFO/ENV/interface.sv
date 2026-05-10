interface fifo_if(input bit clk);

  logic rst;
  
  //write_signals
   logic wr_enb;
   logic full;
   logic empty;
   logic [7:0] wr_data;
   logic [3:0] wr_addr;

//read_signals
   logic rd_enb;
   
   logic [7:0] rd_data;

//write driver clocking block   
   clocking wdr_cb@(posedge clk);
    default input #1 output #1;
	output rst;
	output wr_enb, wr_data, wr_addr;
   endclocking
//write monitor clocking block   
   clocking wmon_cb@(posedge clk);
    default input #10 output #1;
	input rst;
	input wr_enb, wr_data;
   endclocking
//read driver clocking block   
   clocking rdr_cb@(posedge clk);
    default input #1 output #1;
	input rst;
	output rd_enb;
   endclocking
//read monitor clocking block   
   clocking rmon_cb@(posedge clk);
    default input #0 output #1;
	input rst;
	input rd_enb, rd_data,full,empty;
   endclocking
//All modports   
   modport WDR_MP (clocking wdr_cb);
   
   modport WMON_MP (clocking wmon_cb);
   
   modport RDR_MP (clocking rdr_cb);
   
   modport RMON_MP (clocking rmon_cb);
   
 endinterface