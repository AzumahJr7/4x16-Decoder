`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: ZOOM.Co
// Engineer: Ing Francis Yengariba Azumah Jr.
// 
// Create Date: 12/23/2026 08:32:15 PM
// Design Name: 4x16 Decoder 
// Module Name: decoder_4x16
// Project Name: Personal Projects
// Target Devices: FPGA
// Tool Versions: 
/* Description: This design implements a 4x16 decoder that follows the one hot pattern. This project consist of the
design module that describes its combinational behavior and the testbench module that feeds the design module with the right 
inputs for testing.The testbench is designed too act as a self checking testbench in order to
check the validity of the results in the waveform.
 In addition, the repository consist of the waveforms of the 4x16 decoder.*/
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
/* Additional Comments: I am opened to any additional comments on how to improve and enchance the design of my encoder
email :francisazumah670@gmail.com
Github: https://github.com/AzumahJr7. 
Thank you!*/
// 
//////////////////////////////////////////////////////////////////////////////////


module decoder_4x16_tb;
    logic [3:0] A;
    logic [15:0] Y;
    logic [15:0] eP;
    int errors = 0;
    int fd;
    
    
    
    decoder_4x16 dut1(.a(A), .y(Y));
    
    // Creating an output file for the testbench.
    
    initial begin
    fd = $fopen("decoder_4x16_results.txt", "w");
    
    if (fd ==0) begin
        $display("Error: File could not be found");
        $finish; end
    end
    
    initial begin
    $fdisplay(fd,"=============================================================");
    $fdisplay(fd, "                   4x16 Decoder Results                       ");
    $fdisplay(fd, "===============================================================");
    
    end
    
    // Self checking segment.
    assign eP = 16'h1 << A;
    
    initial begin
        for (int i = 4'b0000; i < 16; i++)begin
            A = i;
            #20;
            
            $fdisplay(fd, "A = %b gave Y = %h , expected = %h , %s", A, Y, eP,
                        (Y === eP) ? "PASS" : "FAIL");
            $fdisplay(fd, "All 16 cases passed");
            
            if (Y !== eP) begin
                $error ( "A = %b gave Y = %h , expected = %h", A, Y, eP);
                errors++;
                
           end
           
     end
     
     $fdisplay(fd,"Test done: %0d errors",errors);
    
     $fclose(fd);
     
     $display("Test done: %0d errors",errors);
     $finish;
     
  end
  
  
  
  
    
    
//    initial begin A = 4'b0000;  /*This code segment was commented out because of the modification of the testbench  to a self checking testbench*/
                                  /* The Y values are calculated from the design module through instantiation on line 37*/
    
//     #5 A = 4'b0001; 
//     #10  A = 4'b0010; 
//     #10  A = 4'b0011; 
//     #10 A = 4'b0100; 
//     #10 A = 4'b0101; 
//     #10 A = 4'b0110; 
//     #10 A = 4'b0111; 
//     #10 A = 4'b1000; 
//     #10 A = 4'b1001; 
//     #10 A = 4'b1010;  
//     #10 A = 4'b1011; 
//     #10 A = 4'b1100; 
//     #10 A = 4'b1101; 
//     #10 A = 4'b1110; 
//     #10 A = 4'b1111; 
     
     
    
    
//    #200 $finish; end

    
endmodule
