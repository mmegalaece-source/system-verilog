// Code your testbench here
// or browse Examples
class parent;

 virtual function void display();
    $display("Parent");
  endfunction
endclass

class child extends parent;
  function void display();
    $display("Child");
  endfunction
endclass

module tb;
  parent p;
  child c;
  initial begin
    p=new();
    p=c ;
    p.display();
  end
endmodule



/*  Error-[NOA] Null object access
testbench.sv, 28
  The object at dereference depth 0 is being used before it was 
  constructed/allocated.
  Please make sure that the object is allocated before using it. 
  
  #0 in tb at testbench.sv:28
  #1 in tb 
  
*/
