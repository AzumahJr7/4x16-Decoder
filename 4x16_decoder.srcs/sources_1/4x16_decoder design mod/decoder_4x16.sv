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


module decoder_4x16(
    input logic [3:0] a,
    output logic [15:0] y
    );
    
    always_comb begin // describing decoder as combinational 
        case(a) // listing every possibile input combination and assigning their outputs to the respective branches.
        4'b0000 : y = 16'h1;
        4'b0001 : y = 16'h2;
        4'b0010 : y = 16'h4;
        4'b0011 : y = 16'h8;
        4'b0100 : y = 16'h10;
        4'b0101 : y = 16'h20;
        4'b0110 : y = 16'h40;
        4'b0111 : y = 16'h80;
        4'b1000 : y = 16'h100;
        4'b1001 : y = 16'h200;
        4'b1010 : y = 16'h400;
        4'b1011 : y = 16'h800;
        4'b1100 : y = 16'h1000;
        4'b1101 : y = 16'h2000;
        4'b1110 : y = 16'h4000;
        4'b1111 : y = 16'h8000;
        default : y = 16'h0;
            
        
        endcase
    end
       
        
        
        
endmodule
