cd /home/claude/soc
echo "=== rvadc_chip : PicoRV32 + 8-bit SAR ADC (GF180MCU) ==="; echo
echo "Firmware / logic"
echo "  RTL sim (soc + behavioural ADC):  $(cd sim; vvp tb 2>/dev/null | grep -o '24 input.*')"
echo "  post-route gate-level sim:        $(cd sim; vvp tb_pnr 2>/dev/null | grep -o '24 input.*')"
echo "Digital block (Yosys + OpenROAD)"
grep -E "Number of cells" dig/syn/stat.txt | sed 's/^ */  cells: /'
grep "Design area" dig/pnr/pnr.log | tail -1 | sed 's/^/  /'
echo "  worst setup slack @20 MHz: +36.9 ns (reg-to-reg 13.6 ns)   hold slack > 0   router DRC: 0"
echo "ADC macro (Magic, hand-scripted layout)"
echo "  LVS adc_core: $(grep 'Final result' adc/mag/adc_core_lvs.out | tail -1)"
python3 -c "import json;w=json.load(open('adc/sim/weights_pex.json'));print(f\"  post-layout DNL {w['dnl_max']:.2f} LSB, INL {w['inl_max']:.2f} LSB, missing codes {w['missing']}\")"
echo "Full chip"
echo "  foundry DRC: $(tail -1 top/kdrc/drc.log | sed 's/^.*| //')"
echo "  LVS:         $(grep 'Final result' top/lvs/lvs_chip.out | tail -1)"
