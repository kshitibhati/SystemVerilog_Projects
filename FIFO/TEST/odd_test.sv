class odd_test extends fifo_trans;

  constraint sdata {wr_addr%2==1 -> wr_data >50;}

endclass