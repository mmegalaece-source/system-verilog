// Code your testbench here
// or browse Examples
class parent;

  int a = 10;
  function void display();
    $display("Parent class");
  endfunction

endclass

class child extends parent;

  int b = 20;

  virtual function void display();
    $display("Child class");
    $display("A = %0d", a);
    $display("B = %0d", b);
  endfunction

endclass

module tb;

  parent p;
  child c;

  initial begin
    c = new();
    p = c;

    p.display();
  end

endmodule


/* output :
parent class */
