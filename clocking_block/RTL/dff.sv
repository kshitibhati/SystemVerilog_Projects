module dff (dff_if.DUT dut_if);
always @(posedge dut_if.clk)
if(!dut_if.rstn)
dut_if.q<=0;
else
dut_if.q<=dut_if.d;
endmodule