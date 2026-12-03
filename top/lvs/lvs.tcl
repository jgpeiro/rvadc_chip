set c1 [readnet spice rvadc_chip_lvs.spice]
set c2 [readnet spice /opt/conda/envs/eda/share/pdk/gf180mcuC/libs.ref/gf180mcu_fd_sc_mcu7t5v0/spice/gf180mcu_fd_sc_mcu7t5v0.spice]
readnet spice /home/claude/soc/adc/xschem/lvs/adc_core.spice $c2
readnet spice /home/claude/soc/adc/xschem/lvs/bpsw.spice $c2
readnet spice /home/claude/soc/adc/xschem/lvs/sa_comp.spice $c2
readnet verilog soc_dig_pg.v $c2
readnet spice top_ref.spice $c2
lvs "$c1 rvadc_chip" "$c2 rvadc_chip" /opt/conda/envs/eda/share/pdk/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl lvs_chip.out
