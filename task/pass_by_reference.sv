
module tb;
  function automatic void change(ref int a);
    a = 100;
    $display("Inside function a = %0d", a);
  endfunction
  int x = 10;
  initial begin
    $display("Before function x = %0d", x);
    change(x);
    $display("After function x = %0d", x);
  end
endmodule

/* output :
Before function x = 10
Inside function a = 100
After function x = 100 */
