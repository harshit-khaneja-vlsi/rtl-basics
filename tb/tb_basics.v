// Exhaustive ALU check (all ops x corner operands + random) and
// sequence-detector check vs shift-register reference model.
`timescale 1ns/1ps
module tb_basics;
    reg [7:0] a=8'hFF,b=0; reg [2:0] op=7;
    wire [7:0] y; wire zero,negative,carry,overflow;
    alu8 alu(.a(a),.b(b),.op(op),.y(y),.zero(zero),.negative(negative),
             .carry(carry),.overflow(overflow));
    reg clk=0,rst_n=0,din=0; wire detected;
    seq_detector_1011 sd(.clk(clk),.rst_n(rst_n),.din(din),.detected(detected));
    always #5 clk=~clk;

    integer errors=0, checks=0, seed=32'h99, i, j, k;
    reg [7:0] exp_y; reg exp_c, exp_v;
    reg [7:0] corners [0:7];
    task check_alu(input [7:0] ta, input [7:0] tb, input [2:0] top);
        reg [8:0] w;
        begin
            a=ta; b=tb; op=top; #1;
            exp_c=0; exp_v=0;
            case (top)
                0: begin w={1'b0,ta}+{1'b0,tb}; exp_y=w[7:0]; exp_c=w[8];
                         exp_v=(ta[7]==tb[7])&&(exp_y[7]!=ta[7]); end
                1: begin w={1'b0,ta}-{1'b0,tb}; exp_y=w[7:0]; exp_c=~w[8];
                         exp_v=(ta[7]!=tb[7])&&(exp_y[7]!=ta[7]); end
                2: exp_y=ta&tb; 3: exp_y=ta|tb; 4: exp_y=ta^tb; 5: exp_y=~ta;
                6: begin exp_y={ta[6:0],1'b0}; exp_c=ta[7]; end
                7: begin exp_y={1'b0,ta[7:1]}; exp_c=ta[0]; end
            endcase
            checks=checks+1;
            if (y!==exp_y || carry!==exp_c || overflow!==exp_v ||
                zero!==(exp_y==0) || negative!==exp_y[7]) begin
                errors=errors+1;
                $display("ALU MISMATCH a=%h b=%h op=%0d y=%h exp=%h c=%0d/%0d v=%0d/%0d",
                         ta,tb,top,y,exp_y,carry,exp_c,overflow,exp_v);
            end
        end
    endtask

    reg [3:0] hist; integer detections=0, exp_detections=0;
    initial begin
        corners[0]=8'h00; corners[1]=8'h01; corners[2]=8'h7F; corners[3]=8'h80;
        corners[4]=8'hFF; corners[5]=8'hAA; corners[6]=8'h55; corners[7]=8'h40;
        #10; // settle combinational ALU
        for (k=0;k<8;k=k+1)
          for (i=0;i<8;i=i+1)
            for (j=0;j<8;j=j+1) check_alu(corners[i],corners[j],k[2:0]);
        for (i=0;i<2000;i=i+1)
            check_alu($random(seed),$random(seed),$random(seed)%8);
        $display("ALU checks=%0d errors=%0d", checks, errors);
        // Sequence detector: directed overlapping + 5000 random bits
        rst_n=0; hist=0; #23 rst_n=1;
        for (i=0;i<5011;i=i+1) begin
            @(negedge clk);
            din = (i<11) ? (11'b1011_0110_101 >> (10-i)) & 1
                         : (($random(seed)%100)<50);
            @(posedge clk); #1;
            hist = {hist[2:0], din};
            checks=checks+1;
            if (detected !== (hist==4'b1011)) begin
                errors=errors+1;
                $display("SEQ MISMATCH hist=%b detected=%0d",hist,detected);
            end
            if (detected) detections=detections+1;
            if (hist==4'b1011) exp_detections=exp_detections+1;
        end
        $display("SEQ detections=%0d expected=%0d", detections, exp_detections);
        $display("RESULT checks=%0d errors=%0d", checks, errors);
        if (errors==0) $display("TEST PASSED"); else $display("TEST FAILED");
        $finish;
    end
endmodule
