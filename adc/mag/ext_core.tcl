load adc_core
select top cell
extract do local
extract all
ext2spice lvs
ext2spice -o adc_core_lvs.spice
ext2spice cthresh 0
ext2spice -o adc_core_pex.spice
quit -noprompt
