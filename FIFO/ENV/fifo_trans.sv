class fifo_trans;

//write_signals
   rand bit wr_enb;
   randc bit [3:0] wr_addr;
   rand bit [7:0] wr_data;
   //bit [4:0] wr_ptr;
//read_signals
   rand bit rd_enb;
   randc bit [3:0] rd_addr;
    bit [7:0]rd_data;
   bit full;
   bit empty;


   

//declaring temp_data
   bit [7:0]temp_data;
   
   

   constraint ENB {wr_enb==1'b1; rd_enb==1'b1;}


endclass
