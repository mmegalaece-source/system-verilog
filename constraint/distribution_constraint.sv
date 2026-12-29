// Code your testbench here
// or browse Examples
class transaction;

  rand bit [1:0] mode;
  constraint c_mode {
    mode dist {
      0 := 70,
      1 := 20,
      2 := 10}; }
endclass

module tb;
  initial begin
    transaction tr = new();
    repeat (20) begin
      tr.randomize();
      $display("Mode = %0d", tr.mode);
    end
  end
endmodule

/* output :
Mode = 0
Mode = 0
Mode = 0
Mode = 0
Mode = 0
Mode = 2
Mode = 1
Mode = 0
Mode = 0
Mode = 1
Mode = 0
Mode = 0
Mode = 1
Mode = 0
Mode = 0
Mode = 0
Mode = 0
Mode = 0
Mode = 0
Mode = 0  */
