`timescale 1ns / 1ps

module tb;

    reg clk;
    reg rst;
    wire pulse_out;
  
    pulse_gen dut (
        .clk(clk),
        .rst(rst),
        .pulse_out(pulse_out)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("pulse_gen.vcd");
        $dumpvars(0, tb);

        rst = 1;
        #20;

        rst = 0;

        #200;
        $finish;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | pulse_out=%b", $time, rst, pulse_out);
    end

endmodule
