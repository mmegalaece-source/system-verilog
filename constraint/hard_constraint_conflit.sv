// Code your testbench here
// or browse Examples
class packet;
  rand bit [7:0] data;
  constraint c1 {
    data == 20;
  }
endclass
module tb;
  packet p;
  initial begin
    p = new();
    if(p.randomize() with {data == 30;})
      $display("Data = %0d", p.data);
    else
      $display("Randomization failed");
  end
endmodule

/* output:
Randomization failed */
