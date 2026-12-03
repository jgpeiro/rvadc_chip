// 8-bit SAR controller, Vcm-based switching CDAC.
//   Sampling : top plate X tracks VIN, all bottom plates (C6..C0, Cdummy) at VCM.
//   Bit 7    : compared directly (X = VIN vs VCM).
//   Bit j<7  : cap C_j moves VCM->GND if bit j+1 = 1, VCM->VREF if bit j+1 = 0.
//              X = VCM + VIN - Vtrial, so comp = (X > VCM) = (VIN > Vtrial) = bit value.
// Only one capacitor switches per step -> X stays inside the supply rails.
module sar_ctrl #(parameter NSAMP = 8, parameter NSETTLE = 2) (
    input  wire       clk,
    input  wire       resetn,
    input  wire       start,
    input  wire       comp,         // comparator decision (1: X > VCM)
    output reg        busy,
    output reg        done,
    output reg  [7:0] data,
    output reg        samp,         // top-plate switch X <-> VIN
    output reg  [6:0] cm,           // bottom plate k <-> VCM
    output wire [6:0] pg,           // PMOS gate, active low: bottom plate k -> VREF
    output wire [6:0] ng,           // NMOS gate, active high: bottom plate k -> VSS
    output reg        comp_clk
);
    localparam S_TRACK=0, S_SAMP=1, S_OPEN=2, S_SET=3, S_EVAL=4, S_BBM=5, S_DONE=6;
    reg [2:0] st;
    reg [3:0] cnt;
    reg [2:0] j;
    reg [7:0] b;
    reg [6:0] drv, togndd;
    assign pg = ~(drv & ~togndd);
    assign ng =   drv &  togndd;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            st <= S_TRACK; cnt <= 0; j <= 7; b <= 0; data <= 0; busy <= 0; done <= 0;
            samp <= 1; cm <= 7'h7f; drv <= 0; togndd <= 0; comp_clk <= 0;
        end else case (st)
            S_TRACK: begin
                samp <= 1; cm <= 7'h7f; drv <= 0; comp_clk <= 0;
                if (start) begin busy <= 1; done <= 0; cnt <= 0; st <= S_SAMP; end
            end
            S_SAMP:  begin cnt <= cnt + 1; if (cnt == NSAMP-1) st <= S_OPEN; end
            S_OPEN:  begin samp <= 0; j <= 7; cnt <= 0; st <= S_SET; end
            S_SET:   begin cnt <= cnt + 1; if (cnt == NSETTLE-1) begin comp_clk <= 1; st <= S_EVAL; end end
            S_EVAL:  begin
                comp_clk <= 0; b[j] <= comp; cnt <= 0;
                if (j == 0) st <= S_DONE;
                else begin cm[j-1] <= 0; togndd[j-1] <= comp; st <= S_BBM; end   // open VCM switch first
            end
            S_BBM:   begin drv[j-1] <= 1; j <= j - 1; st <= S_SET; end            // then drive VREF/GND
            S_DONE:  begin data <= b; done <= 1; busy <= 0; drv <= 0; st <= S_TRACK; end
        endcase
    end
endmodule
