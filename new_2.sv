module string_example();
	string my_name;
	string temp_str;
	integer i;
	real f;
	bit [31:0] b;
	reg [31:0] h;
	reg [31:0] o;
		
	initial begin
	  $display("NAME : %s",my_name);
	  my_name = "HIREN";                              // assign to my_name "HIREN"
	  $display("NAME : %s",my_name);
	  
	  temp_str = my_name;                            // assign to temp_str, my_name
	  $display("TEMP STR : %s",temp_str);
	  
	  i = my_name.len();                             // return the numbers of characters in my_name string
	  $display("NAME : %s contains %d characters",my_name,i);
	  
	  my_name.putc(3,"k");                         // replace the 4rd characters with "";
	  $display("NAME : %s",my_name);
	  
	  my_name.putc(0,"1");                         // replace the 2nd characters with first characters of string litterl "patel"
	  $display("NAME : %s",my_name);
	  
	  // my_name.putc(2,temp_str);                   // replace the 2nd characters with first characters of string variable temp_str
	  // $display("NAME : %s",my_name);	
	  
	  // temp_str = my_name.getc(1);                 // returns the 1st characters of string variable my_name to temp_str
	  // $display("NAME : %s",temp_str);
	  
	  temp_str = my_name.tolower();                  // return string with string my_name converted to lower case
	  $display("lower case name : %s",temp_str);
	  
	  my_name = "patel";
	  
	  temp_str = my_name.toupper();                  // return string with string my_name converted to upper case
	  $display("upper case name : %s",temp_str);
	  
	  i = my_name.compare(temp_str);                 // compare to strings with case sensitive
	  if(i==0)
	  $display("Sting %s and %s are matches",my_name,temp_str);
	  else
	  $display("Sting %s and %s are not matches",my_name,temp_str);
	  
	  my_name = "GOOD";
	  temp_str = "gooD";
	  
	  i = my_name.icompare(temp_str);                // compare to strings with case sensitive
	  if(i==1)
	  $display("Sting %s and %s are matches",my_name,temp_str);
	  else
	  $display("Sting %s and %s are not matches",my_name,temp_str);
	  
	  temp_str = my_name.substr(1,3);                // returns the 1st to 3rd charactes of my_name string variable 
	  $display("sub string of my_name is %s",temp_str);
	  
	  my_name = "-123123";                           // atoi() returns the integer number of string in my_name and ignores other than number and underscore 
	  i = my_name.atoi();                            // only minus sign allowed
	  $display("integer of string %s is %d",my_name,i);
	  
	  my_name = "15_1234_1234";                           // atohex() returns the integer number of string in my_name and ignores other than number and underscore 
	  h = my_name.atohex();                              // NO sign allowed   confirm the size to fully accomodates whole conversion	
	  $display("hex of string %s is %h",my_name,h);
	  
	  my_name = "12348";                                  // atooct() returns the integer number of string in my_name and ignores other than number and underscore 
	  o = my_name.atooct();                               // NO sign allowed   confirm the size to fully accomodates whole conversion 
	  $display("octal of string %s is %o",my_name,o);
	
	  my_name = "1010101010111";                           // atobin() returns the integer number of string in my_name and ignores other than number and underscore 
	  b = my_name.atobin();                                 // NO sign allowed   confirm the size to fully accomodates whole conversion 
	  $display("binary of string %s is %b",my_name,b);
	  
	  my_name = "-23.56";                                  // atoreal() returns the integer number of string in my_name and ignores other than number and underscore 
	  f = my_name.atoreal();                               // only minus sign allowed   confirm the size to fully accomodates whole conversion 
	  $display("real of string %h is %f",my_name,f);
	  
	  i = 32'd2147483647;                         
	  my_name.itoa(i);                           
	  $display("string of integer %d is %s",i,my_name);
	  
	  h = 32'h12312_15;                         
	  my_name.hextoa(h);                           
	  $display("string of hex %h is %s",h,my_name);
	  
	  o = 32'o123123;                         
	  my_name.octtoa(o);                           
	  $display("string of octal %o is %s",o,my_name);
	  
	  b = 32'b10101110;                         
	  my_name.bintoa(b);                           
	  $display("string of binary %b is %s",b,my_name);
	  
	  f = -123.123;                         
	  my_name.realtoa(f);                           
	  $display("string of real %f is %s",f,my_name);
	  
	end
endmodule