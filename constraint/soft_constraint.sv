// Code your testbench here
// or browse Examples
class packet;
  rand bit [7:0] data;
  rand bit [7:0]value;
  constraint c1 {
      soft data == 20;
  }
endclass
module tb;
  packet p;
  initial begin
    p = new();
    repeat(3) begin
      if(p.randomize())
        $display("Data = %0d", p.data);
    end
    if(p.randomize() with {value == 30;})
      $display("Inline Data = %0d", p.value);
  end
endmodule

/* output:
Data = 20
Data = 20
Data = 20
Inline Data = 30  */
