// Drives the real SAR RTL with a given decision sequence and logs its outputs every clock (for analog co-sim)
`timescale 1ns/1ps
module tb_sar_stim;
    reg clk = 0, resetn = 0, start = 0; always #25 clk = ~clk;
    reg [7:0] dec; integer idx = 0, f; reg [8*64-1:0] fname;
    wire samp, comp_clk; wire [6:0] cm, pg, ng; wire [7:0] data; wire busy, done;
    wire comp = dec[7-idx];
    sar_ctrl #(.NSAMP(8), .NSETTLE(2)) u (.clk(clk), .resetn(resetn), .start(start), .comp(comp),
        .busy(busy), .done(done), .data(data), .samp(samp), .cm(cm), .pg(pg), .ng(ng), .comp_clk(comp_clk));
    always @(negedge comp_clk) if (resetn) idx = idx + 1;   // ignore the x->0 transition at reset
    initial begin
        if (!$value$plusargs("dec=%b", dec)) dec = 0;
        if (!$value$plusargs("out=%s", fname)) fname = "stim.txt";
        f = $fopen(fname);
        #10 resetn = 1;
        @(posedge clk); #1 start = 1; @(posedge clk); #1 start = 0;
        repeat (50) @(posedge clk);
        $fclose(f); $finish;
    end
    always @(posedge clk) #1 $fdisplay(f, "%0t %b %b %b %b %b %b", $time, samp, cm, pg, ng, comp_clk, done);
endmodule
