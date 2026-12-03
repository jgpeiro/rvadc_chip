// Digital block: PicoRV32 (RV32E subset) + ROM + GPIO + SAR ADC peripheral.
//   0x0000_0000  ROM (firmware, 64 words)
//   0x1000_0000  GPIO_OUT  [7:0]            (R/W)
//   0x2000_0000  ADC_CTRL  W: bit0=start   R: {done, busy}
//   0x2000_0004  ADC_DATA  R: [7:0]
module soc_dig (
    input  wire       clk,
    input  wire       resetn,
    output reg  [7:0] gpio_out,
    // ADC macro interface
    output wire       samp,
    output wire [6:0] cm, pg, ng,
    output wire       comp_clk,
    input  wire       comp_p, comp_n
);
    // reset synchronizer
    reg [1:0] rs;
    always @(posedge clk or negedge resetn)
        if (!resetn) rs <= 2'b00; else rs <= {rs[0], 1'b1};
    wire rstn = rs[1];

    wire        mem_valid, mem_instr;
    wire [31:0] mem_addr, mem_wdata;
    wire [3:0]  mem_wstrb;
    reg  [31:0] mem_rdata;
    wire        mem_ready = mem_valid;

    picorv32 #(
        .ENABLE_COUNTERS(0), .ENABLE_COUNTERS64(0), .ENABLE_REGS_16_31(0), .ENABLE_REGS_DUALPORT(1),
        .LATCHED_MEM_RDATA(0), .TWO_STAGE_SHIFT(0), .BARREL_SHIFTER(0), .TWO_CYCLE_COMPARE(0),
        .TWO_CYCLE_ALU(0), .COMPRESSED_ISA(0), .CATCH_MISALIGN(0), .CATCH_ILLINSN(0),
        .ENABLE_PCPI(0), .ENABLE_MUL(0), .ENABLE_FAST_MUL(0), .ENABLE_DIV(0), .ENABLE_IRQ(0),
        .ENABLE_TRACE(0), .REGS_INIT_ZERO(0), .PROGADDR_RESET(32'h0), .STACKADDR(32'h0)
    ) cpu (
        .clk(clk), .resetn(rstn), .trap(),
        .mem_valid(mem_valid), .mem_instr(mem_instr), .mem_ready(mem_ready),
        .mem_addr(mem_addr), .mem_wdata(mem_wdata), .mem_wstrb(mem_wstrb), .mem_rdata(mem_rdata),
        .mem_la_read(), .mem_la_write(), .mem_la_addr(), .mem_la_wdata(), .mem_la_wstrb(),
        .pcpi_valid(), .pcpi_insn(), .pcpi_rs1(), .pcpi_rs2(), .pcpi_wr(1'b0), .pcpi_rd(32'h0),
        .pcpi_wait(1'b0), .pcpi_ready(1'b0), .irq(32'h0), .eoi(), .trace_valid(), .trace_data()
    );

    wire sel_rom  = mem_addr[31:28] == 4'h0;
    wire sel_gpio = mem_addr[31:28] == 4'h1;
    wire sel_adc  = mem_addr[31:28] == 4'h2;
    wire wr = mem_valid && |mem_wstrb;

    wire [31:0] rom_data;
    rom firmware (.addr(mem_addr[7:2]), .data(rom_data));

    wire adc_busy, adc_done; wire [7:0] adc_data;
    wire adc_start = wr && sel_adc && !mem_addr[2] && mem_wdata[0];

    always @(posedge clk or negedge rstn)
        if (!rstn) gpio_out <= 8'h00;
        else if (wr && sel_gpio) gpio_out <= mem_wdata[7:0];

    always @* begin
        mem_rdata = 32'h0;
        if (sel_rom)       mem_rdata = rom_data;
        else if (sel_gpio) mem_rdata = {24'h0, gpio_out};
        else if (sel_adc)  mem_rdata = mem_addr[2] ? {24'h0, adc_data} : {30'h0, adc_done, adc_busy};
    end

    sar_ctrl #(.NSAMP(8), .NSETTLE(2)) sar (
        .clk(clk), .resetn(rstn), .start(adc_start), .comp(comp_p),
        .busy(adc_busy), .done(adc_done), .data(adc_data),
        .samp(samp), .cm(cm), .pg(pg), .ng(ng), .comp_clk(comp_clk)
    );
endmodule
