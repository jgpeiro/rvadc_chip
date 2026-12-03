module rvadc_chip (clk, resetn, gpio_out, VIN, VCM, VREF, VDD, VSS);
 input clk; input resetn; output [7:0] gpio_out; inout VIN; inout VCM; inout VREF; inout VDD; inout VSS;
 wire samp, comp_clk, comp_p, comp_n; wire [6:0] cm, pg, ng;
 soc_dig XDIG (.VDD(VDD), .VSS(VSS), .clk(clk), .resetn(resetn), .gpio_out(gpio_out), .samp(samp), .cm(cm), .pg(pg), .ng(ng), .comp_clk(comp_clk), .comp_p(comp_p), .comp_n(comp_n));
 adc_core XADC (.VIN(VIN), .VREF(VREF), .VCM(VCM), .SAMP(samp), .COMP_CLK(comp_clk), .COMP_P(comp_p), .COMP_N(comp_n), .VDD(VDD), .VSS(VSS),
   .CM0(cm[0]), .PG0(pg[0]), .NG0(ng[0]), .CM1(cm[1]), .PG1(pg[1]), .NG1(ng[1]), .CM2(cm[2]), .PG2(pg[2]), .NG2(ng[2]), .CM3(cm[3]), .PG3(pg[3]), .NG3(ng[3]), .CM4(cm[4]), .PG4(pg[4]), .NG4(ng[4]), .CM5(cm[5]), .PG5(pg[5]), .NG5(ng[5]), .CM6(cm[6]), .PG6(pg[6]), .NG6(ng[6]));
endmodule
