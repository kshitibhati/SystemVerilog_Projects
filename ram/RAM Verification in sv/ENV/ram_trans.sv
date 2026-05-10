//we takes all the signals in transection file which we have in dut                                \\
                                                                                                   \\
//---------------------------------------------------------------------------------------------------\\

class ram_trans;

//-----//write_signals//-----------------------------------------------------------\\
   
   rand bit wr_enb;
   randc bit [3:0] wr_addr;
   rand bit [7:0] wr_data;

//-----//read_signals//-------------------------------------------------------------\\
   
   rand bit rd_enb;
   randc bit [3:0] rd_addr;
   rand bit [7:0]rd_data;

//-----//declaring temp_data//-------------------------------------------------------\\
   
   bit [7:0]temp_data;
   
   
//-----//for making wr/rd_enb=1//-----------------------------------------------------\\

   constraint ENB {wr_enb==1'b1; rd_enb==1'b1;}


endclass
