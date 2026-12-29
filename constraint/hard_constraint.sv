// Code your testbench here
// or browse Examples
class packet;
  rand bit [7:0] data;
  constraint c1 {
    data inside {[10:50]};
  }
endclass

module tb;
  packet p;
  initial begin
    p = new();
    repeat(5) begin
      if(p.randomize())
        $display("Data = %0d", p.data);
      else
        $display("Randomization failed");
    end
  end
endmodule

/* output :
Data = 18
Data = 19
Data = 35
Data = 41
Data = 19  */
