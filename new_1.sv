module str;
string A;
string B;
string my_name;
integer i;
initial
begin
A = "50";
B = "Bench";
  
$display(" %d ",A.len() );
$display("******** %s ",A.getc(0) );
$display(" %s ",A.tolower);
$display(" %s ",B.toupper);
$display(" d1111%d ",B.compare(A) );
$display(" %d ",A.compare("test") );
$display(" %d ",A.compare("TEST") );
$display(" %s ",A.substr(0,3) ); //A = "111";
$display(" %d ",A.atoi() );
my_name = "-1231_2323";                           // atoi() returns the integer number of string in my_name and ignores other than number and underscore 
	  i = my_name.atoi();                            // only minus sign allowed
	  $display("integer of string %s is %d",my_name,i);
end
endmodule
