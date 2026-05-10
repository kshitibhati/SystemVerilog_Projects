/* Interface will group the signals, specifies the direction (Modport) and Synchronize the signals(Clocking Block).*/
--------------------------------------------------------------------------------------------------------------------//

interface ram_if(input bit clk);

  logic rst;
  
//------//write_signals//---------------------------------------------//
   logic wr_enb;
   logic [3:0] wr_addr;
   logic [7:0] wr_data;

//-----//read_signals//----------------------------------------------//
   logic rd_enb;
   logic [3:0] rd_addr;
   logic [7:0] rd_data;

//-----//write driver clocking block//-------------------------------//  
   clocking wdr_cb@(posedge clk);
    default input #1 output #1;
	output rst;
	output wr_enb, wr_addr, wr_data;
   endclocking

//-----//write monitor clocking block//------------------------------//   
   clocking wmon_cb@(posedge clk);
    default input #2 output #1;
	input rst;
	input wr_enb, wr_addr, wr_data;
   endclocking
   
//-----//read driver clocking block//-------------------------------//  
   clocking rdr_cb@(posedge clk);
    default input #1 output #1;
	input rst;
	output rd_enb, rd_addr;
   endclocking
   
//-----//read monitor clocking block//-----------------------------//  
   clocking rmon_cb@(posedge clk);
    default input #0 output #1;
	input rst;
	input rd_enb, rd_addr, rd_data;
   endclocking
   
//-----//All modports//-------------------------------------------//   
   modport WDR_MP (clocking wdr_cb);
   
   modport WMON_MP (clocking wmon_cb);
   
   modport RDR_MP (clocking rdr_cb);
   
   modport RMON_MP (clocking rmon_cb);
   
 endinterface