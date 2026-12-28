
virtual class alu;
  pure virtual function void operation();
endclass

class addition extends alu;
  function void operation();
    int a = 10;
    int b = 20;
    $display("Addition = %0d", a+b);
  endfunction
endclass

module tb;
  addition a;
  initial begin
    a = new();
    a.operation();
  end
endmodule


    /*  output:
    Addition = 30 */
