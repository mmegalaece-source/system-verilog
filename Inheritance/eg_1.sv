class parent;

  function void display();
    $display("Parent class");
  endfunction

endclass

class child extends parent;

endclass

module tb;
  child c;

  initial begin
    c = new();
    c.display();
  end
endmodule

/* output :
Parent class */
