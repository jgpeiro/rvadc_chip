load $::env(CELL)
select top cell
extract do local
extract all
ext2spice lvs
ext2spice -o $::env(CELL)_lvs.spice
quit -noprompt
