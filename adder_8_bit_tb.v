`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.12.2026 18:46:41
// Design Name: 
// Module Name: adder_8_bit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module adder_8_bit_tb(

    reg  [7:0] a, b;
    reg        cin;
    wire [7:0] sum;
    wire       cout;

    adder_8bit uut(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $monitor("a=%d b=%d cin=%b -> sum=%d cout=%b", a, b, cin, sum, cout);
        a = 0;   b = 0;   cin = 0; #10;
        a = 5;   b = 3;   cin = 0; #10;
        a = 100; b = 27;  cin = 0; #10;
        a = 255; b = 1;   cin = 0; #10;
        a = 255; b = 255; cin = 1; #10;
        $finish;
    end

endmodule
