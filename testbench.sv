`timescale 1ns/1ps
module tb_bms_controller;
  reg clk, rst;
  reg [7:0] v1, v2, v3, v4, temp;
  wire [3:0] bal_en;
  wire contactor_on, fault_flag;
  wire [1:0] state;

  bms_controller dut (
    .clk(clk),
    .rst(rst),
    .v1(v1), .v2(v2), .v3(v3), .v4(v4),
    .temp(temp),
    .bal_en(bal_en),
    .contactor_on(contactor_on),
    .fault_flag(fault_flag),
    .state(state)
  );
  always #5 clk = ~clk;
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_bms_controller);
    clk = 0; rst = 1;
    v1 = 8'd180; v2 = 8'd180; v3 = 8'd180; v4 = 8'd180; 
    temp = 8'd30;                                       
    #15;
    rst = 0;
    #20;
    v1 = 8'd205; v3 = 8'd202;
    #30;
    v1 = 8'd195; v3 = 8'd196;
    #20;
    v2 = 8'd212;
    #20;
    v2 = 8'd180;
    #20;
    rst = 1; #10;
    rst = 0; #20;
    temp = 8'd65;
    #20;
    $finish;
  end
endmodule