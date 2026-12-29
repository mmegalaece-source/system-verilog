// Code your testbench here
// or browse Examples
class transaction;
  rand bit [7:0] opcode;
  constraint c_opcode {
    opcode inside {0, 1, 2, 4, 8};
  }
endclass

module tb;
  initial begin
    transaction tr = new();
    repeat (5) begin
      tr.randomize();
      $display("Opcode = %0d", tr.opcode);
    end
  end
endmodule


/* output:
Opcode = 4
Opcode = 0
Opcode = 8
Opcode = 0
Opcode = 1  */
