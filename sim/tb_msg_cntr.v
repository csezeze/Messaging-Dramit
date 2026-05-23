`timescale 1ns / 1ps



module tb_msg_cntr(

    );
    
    reg [3:0] sent;
    wire [14:0] remaining;
    
    msg_cntr cntr1 (sent, remaining);
    
    initial begin
        sent = 4'd15; #10
        sent = 4'd14; #10
        sent = 4'd13; #10
        sent = 4'd12; #10
        sent = 4'd11; #10
        sent = 4'd10; #10
        sent = 4'd9; #10
        sent = 4'd8; #10
        sent = 4'd7; #10
        sent = 4'd6; #10
        sent = 4'd5; #10
        sent = 4'd4; #10
        sent = 4'd3; #10
        sent = 4'd2; #10
        sent = 4'd1; #10
        sent = 4'd0;
    end
    
endmodule
