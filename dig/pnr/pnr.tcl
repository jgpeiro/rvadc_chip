set PDK $::env(PDKPATH); set SC gf180mcu_fd_sc_mcu7t5v0; set L $PDK/libs.ref/$SC
read_lef $L/techlef/${SC}__nom.tlef
read_lef $L/lef/$SC.lef
read_liberty $L/lib/${SC}__tt_025C_5v00.lib
read_verilog ../syn/soc_dig_syn.v
link_design soc_dig
read_sdc soc_dig.sdc
# ---- floorplan 560 x 560 um
initialize_floorplan -site GF018hv5v_mcu_sc7 -die_area "0 0 620 620" -core_area "28 28 592 592"
make_tracks Metal1 -x_offset 0.28 -x_pitch 0.56 -y_offset 0.28 -y_pitch 0.56
make_tracks Metal2 -x_offset 0.28 -x_pitch 0.56 -y_offset 0.28 -y_pitch 0.56
make_tracks Metal3 -x_offset 0.28 -x_pitch 0.56 -y_offset 0.28 -y_pitch 0.56
make_tracks Metal4 -x_offset 0.28 -x_pitch 0.56 -y_offset 0.28 -y_pitch 0.56
make_tracks Metal5 -x_offset 0.45 -x_pitch 0.9 -y_offset 0.45 -y_pitch 0.9
tapcell -distance 20 -tapcell_master ${SC}__filltie -endcap_master ${SC}__endcap
source pins.tcl
# ---- power: ring (Metal5 horizontal / Metal4 vertical), Metal1 rails, Metal4 straps
add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VDD -pin_pattern {^VNW$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
add_global_connection -net VSS -pin_pattern {^VPW$} -ground
set_voltage_domain -name CORE -power VDD -ground VSS
define_pdn_grid -name core -voltage_domains CORE
add_pdn_ring -grid core -layers {Metal5 Metal4} -widths {1.6 1.6} -spacings {1.7 1.7} -core_offsets {4 4}
add_pdn_stripe -grid core -layer Metal1 -width 0.6 -followpins -extend_to_core_ring
add_pdn_stripe -grid core -layer Metal4 -width 1.6 -pitch 50 -offset 20 -extend_to_core_ring
add_pdn_connect -grid core -layers {Metal1 Metal4}
add_pdn_connect -grid core -layers {Metal4 Metal5}
pdngen
# ---- placement
set_wire_rc -layer Metal2
global_placement -density 0.55
estimate_parasitics -placement
repair_design
detailed_placement
# ---- clock tree
clock_tree_synthesis -root_buf ${SC}__clkbuf_16 -buf_list "${SC}__clkbuf_4 ${SC}__clkbuf_8" -sink_clustering_enable
set_propagated_clock [all_clocks]
estimate_parasitics -placement
repair_timing -hold
detailed_placement
check_placement
# ---- routing
set_routing_layers -signal Metal2-Metal4 -clock Metal2-Metal4
global_route -guide_file route.guide -congestion_iterations 50
detailed_route -output_drc route_drc.rpt -verbose 0
filler_placement ${SC}__fill_*
check_placement
write_def soc_dig.def
write_verilog -include_pwr_gnd soc_dig_pnr.v
write_verilog soc_dig_pnr_nopg.v
estimate_parasitics -global_routing
report_design_area
report_checks -path_delay max -digits 3 > sta_max.rpt
report_checks -path_delay min -digits 3 > sta_min.rpt
report_tns; report_wns
report_power > power.rpt
exit
