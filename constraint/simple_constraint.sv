// Code your testbench here
// or browse Examples
class transaction;
  rand bit [7:0] data;
  constraint c1 {
    data > 10;
    data < 100;
  }
endclass

module tb;
  initial begin
    transaction tr = new();
    repeat (5) begin
      if (tr.randomize())
        $display("Data = %0d", tr.data);
    end
  end
endmodule


/*  output :
Data = 13
Data = 26
Data = 23
Data = 76
Data = 55  */
