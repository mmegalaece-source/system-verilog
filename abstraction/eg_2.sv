// Code your testbench here
// or browse Examples
virtual class vehicle;
  pure virtual function void start();
endclass

class car extends vehicle;
  function void start();
    $display("Car started");
  endfunction
endclass

module tb;
  car c1;
  initial begin
    c1 = new();
    c1.start();
  end
endmodule


    /* output:
     Car started */
