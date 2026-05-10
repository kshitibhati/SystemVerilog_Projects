class even_test extends fifo_trans;

  constraint sdata {wr_addr%2==0 -> wr_data <50;}

endclass