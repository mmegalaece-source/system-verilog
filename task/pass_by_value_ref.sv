
module tb;

  // Pass by value
  function void value_change(input int a);
    a = 50;
    $display("Inside value function = %0d", a);
  endfunction

  // Pass by reference
  function automatic void ref_change(ref int b);
    b = 100;
    $display("Inside reference function = %0d", b);
  endfunction
  int x = 10;
  int y = 20;
  initial begin
    $display("Before value call x = %0d", x);
    value_change(x);
    $display("After value call x = %0d", x);
    $display("----------------------");
    $display("Before ref call y = %0d", y);
    ref_change(y);
    $display("After ref call y = %0d", y);
  end
endmodule


/* output:
Before value call x = 10
Inside value function = 50
After value call x = 10
----------------------
Before ref call y = 20
Inside reference function = 100
After ref call y = 100 */
