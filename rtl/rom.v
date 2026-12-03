// Auto-generated from fw/fw.S
module rom (input wire [5:0] addr, output reg [31:0] data);
  always @* case (addr)
    6'd0: data = 32'h200000b7;
    6'd1: data = 32'h10000137;
    6'd2: data = 32'h00100293;
    6'd3: data = 32'h0050a023;
    6'd4: data = 32'h0000a183;
    6'd5: data = 32'h0021f193;
    6'd6: data = 32'hfe018ce3;
    6'd7: data = 32'h0040a203;
    6'd8: data = 32'h00412023;
    6'd9: data = 32'hfe9ff06f;
    default: data = 32'h00000013;  // nop
  endcase
endmodule
