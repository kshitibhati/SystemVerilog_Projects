module test ();
initial begin
top.DRV.reset();
for (int i=0;i<8;i++)
top.DRV.drive({$random});
#20 $finish;
end
endmodule
