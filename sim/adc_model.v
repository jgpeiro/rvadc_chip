// Behavioural model of the Vcm-based SAR analog macro (charge-conservation on the top plate)
`timescale 1ns/1ps
module adc_model (
    input real vin, input real vref, input real vcm,
    input wire samp, input wire [6:0] cm, pg, ng,
    input wire comp_clk,
    output reg comp_p, output reg comp_n
);
    real q, x, vb; integer i;
    // weights: C6..C0 = 64..1 units, dummy = 1 unit (always at VCM), Ctot = 128
    always @(negedge samp) q = 0.0;   // reference: top plate = VIN, bottoms = VCM at sampling
    function real vbot(input integer k);
        vbot = (!pg[k]) ? vref : (ng[k] ? 0.0 : vcm);
    endfunction
    always @(posedge comp_clk) begin
        x = vin_s;
        for (i = 0; i < 7; i = i + 1) x = x + (vbot(i) - vcm) * (1 << i) / 128.0;
        #5; comp_p = (x > vcm); comp_n = !(x > vcm);
    end
    real vin_s; always @(negedge samp) vin_s = vin;
    always @(negedge comp_clk) begin #2; comp_p = 0; comp_n = 0; end
    initial begin comp_p = 0; comp_n = 0; end
endmodule
