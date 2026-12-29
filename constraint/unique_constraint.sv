// Code your testbench here
// or browse Examples
class transaction;
  rand bit [3:0] data[5];
  constraint c_unique {
    unique {data};
  }
  constraint c_range {
    foreach (data[i])
      data[i] inside {[1:10]};
  }
endclass

module tb;
  initial begin
    transaction tr = new();
    if (tr.randomize()) begin
      foreach (tr.data[i])
        $display("data[%0d] = %0d",i, tr.data[i]);
    end
  end
endmodule

/* output :
data[0] = 6
data[1] = 2
data[2] = 9
data[3] = 4
data[4] = 7  */
