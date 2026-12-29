// Code your testbench here
// or browse Examples
class transaction;
  rand bit mode;
  rand bit [7:0] data;
  constraint c_data {
    (mode == 0) -> (data inside {[10:50]});
    (mode == 1) -> (data inside {[100:200]});
  }
endclass

module tb;
  initial begin
    transaction tr = new();
    repeat (5) begin
      if (tr.randomize())
        $display("Mode = %0d, Data = %0d", tr.mode, tr.data);
    end
  end
endmodule

/* output:
Mode = 1, Data = 118
Mode = 1, Data = 190
Mode = 0, Data = 48
Mode = 1, Data = 141
Mode = 1, Data = 160  */
