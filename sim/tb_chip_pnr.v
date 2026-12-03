`timescale 1ns/1ps
module tb_chip;
    reg clk = 0, resetn = 0;
    always #25 clk = ~clk;                       // 20 MHz
    wire [7:0] gpio; wire samp, comp_clk, comp_p, comp_n; wire [6:0] cm, pg, ng;
    real vin = 0.0, vref = 5.0, vcm = 2.5;
    soc_dig dut (.clk(clk), .resetn(resetn), .gpio_out(gpio), .samp(samp), .cm(cm), .pg(pg), .ng(ng), .comp_clk(comp_clk), .comp_p(comp_p), .comp_n(comp_n));
    adc_model adc (.vin(vin), .vref(vref), .vcm(vcm), .samp(samp), .cm(cm), .pg(pg), .ng(ng), .comp_clk(comp_clk), .comp_p(comp_p), .comp_n(comp_n));
    integer k, errors = 0, ideal, f;
    real vtest;
    initial begin
        $dumpfile("tb_chip_pnr.vcd"); $dumpvars(0, tb_chip);
        f = $fopen("gpio_log_pnr.txt");
        #200 resetn = 1;
        for (k = 0; k < 24; k = k + 1) begin
            vtest = 0.05 + k * 4.9 / 23.0;
            vin = vtest;
            @(posedge dut.adc_done); @(posedge dut.adc_done);   // 2nd conversion fully after the step
            repeat (20) @(posedge clk);                         // firmware copies result to GPIO
            ideal = $rtoi(vtest / vref * 256.0); if (ideal > 255) ideal = 255;
            $fdisplay(f, "%0d %f %0d %0d %0t", k, vtest, gpio, ideal, $time);
            if (gpio !== ideal) begin errors = errors + 1; $display("MISMATCH vin=%f gpio=%0d ideal=%0d", vtest, gpio, ideal); end
        end
        $display("SoC+ADC post-route gate-level test: %0d input levels, %0d mismatches", k, errors);
        $fclose(f); $finish;
    end
    initial begin #2000000 $display("TIMEOUT"); $finish; end
endmodule
