gds readonly true
gds read /home/claude/soc/dig/pnr/soc_dig.gds
load rvadc_chip
select top cell
extract do local
extract no capacitance
extract all
ext2spice lvs
ext2spice -o lvs/rvadc_chip_lvs.spice
quit -noprompt
