proc p {layer x1 y1 x2 y2} { box values ${x1}um ${y1}um ${x2}um ${y2}um; paint $layer }
gds readonly true
gds rescale false
gds read /home/claude/soc/dig/pnr/soc_dig.gds
load adc_core
load rvadc_chip -force
snap internal
box values 0um 0um 0um 0um
getcell soc_dig child 0 0
identify XDIG
box values 190.0um 656.0um 190.0um 656.0um
getcell adc_core child 0 0
identify XADC
p metal2 190.280 618.000 191.300 640.800
p metal2 212.120 618.000 213.000 640.800
p metal2 209.150 618.000 210.120 640.800
p metal2 214.100 618.000 215.160 640.800
p metal2 235.640 618.000 236.600 640.800
p metal2 232.750 618.000 233.640 640.800
p metal2 237.700 618.000 238.680 640.800
p metal2 259.160 618.000 260.200 640.800
p metal2 256.350 618.000 257.160 640.800
p metal2 261.300 618.000 262.200 640.800
p metal2 283.000 618.000 284.040 640.800
p metal2 279.880 618.000 280.750 640.800
p metal2 284.900 618.000 285.720 640.800
p metal2 306.600 618.000 307.560 640.800
p metal2 303.400 618.000 304.350 640.800
p metal2 308.440 618.000 309.300 640.800
p metal2 330.200 618.000 331.080 640.800
p metal2 326.920 618.000 327.950 640.800
p metal2 331.960 618.000 332.900 640.800
p metal2 353.800 618.000 354.600 640.800
p metal2 350.750 618.000 351.800 640.800
p metal2 361.000 618.000 361.880 640.800
p metal2 379.000 618.000 379.800 640.800
p metal2 409.000 618.000 410.040 640.800
p metal2 414.840 618.000 415.800 640.800
p metal2 371.500 627.600 372.300 640.800
p metal2 371.500 627.600 372.300 628.400
p metal3 371.500 627.600 372.300 628.400
p via2 371.650 627.750 372.150 628.250
p metal3 371.500 627.400 650.000 628.600
p metal4 -32.000 -30.000 -26.000 752.200
p metal4 -22.000 -30.000 -16.000 752.200
p metal5 -31.000 119.200 24.800 120.800
p metal4 -29.600 119.400 -28.400 120.600
p metal5 -29.600 119.400 -28.400 120.600
p via4 -29.300 119.700 -28.700 120.300
p metal4 23.400 119.400 24.600 120.600
p metal5 23.400 119.400 24.600 120.600
p via4 23.700 119.700 24.300 120.300
p metal5 -21.000 139.200 21.500 140.800
p metal4 -19.600 139.400 -18.400 140.600
p metal5 -19.600 139.400 -18.400 140.600
p via4 -19.300 139.700 -18.700 140.300
p metal4 20.100 139.400 21.300 140.600
p metal5 20.100 139.400 21.300 140.600
p via4 20.400 139.700 21.000 140.300
p metal5 -31.000 309.200 24.800 310.800
p metal4 -29.600 309.400 -28.400 310.600
p metal5 -29.600 309.400 -28.400 310.600
p via4 -29.300 309.700 -28.700 310.300
p metal4 23.400 309.400 24.600 310.600
p metal5 23.400 309.400 24.600 310.600
p via4 23.700 309.700 24.300 310.300
p metal5 -21.000 329.200 21.500 330.800
p metal4 -19.600 329.400 -18.400 330.600
p metal5 -19.600 329.400 -18.400 330.600
p via4 -19.300 329.700 -18.700 330.300
p metal4 20.100 329.400 21.300 330.600
p metal5 20.100 329.400 21.300 330.600
p via4 20.400 329.700 21.000 330.300
p metal5 -31.000 499.200 24.800 500.800
p metal4 -29.600 499.400 -28.400 500.600
p metal5 -29.600 499.400 -28.400 500.600
p via4 -29.300 499.700 -28.700 500.300
p metal4 23.400 499.400 24.600 500.600
p metal5 23.400 499.400 24.600 500.600
p via4 23.700 499.700 24.300 500.300
p metal5 -21.000 519.200 21.500 520.800
p metal4 -19.600 519.400 -18.400 520.600
p metal5 -19.600 519.400 -18.400 520.600
p via4 -19.300 519.700 -18.700 520.300
p metal4 20.100 519.400 21.300 520.600
p metal5 20.100 519.400 21.300 520.600
p via4 20.400 519.700 21.000 520.300
p metal1 -19.600 656.000 186.500 657.000
p metal1 -19.600 655.900 -18.400 657.100
p metal2 -19.600 655.900 -18.400 657.100
p via1 -19.250 656.250 -18.750 656.750
p metal2 -19.600 655.900 -18.400 657.100
p metal3 -19.600 655.900 -18.400 657.100
p via2 -19.250 656.250 -18.750 656.750
p metal3 -19.600 655.900 -18.400 657.100
p metal4 -19.600 655.900 -18.400 657.100
p via3 -19.250 656.250 -18.750 656.750
p metal1 -29.600 671.500 186.500 672.500
p metal1 -29.600 671.400 -28.400 672.600
p metal2 -29.600 671.400 -28.400 672.600
p via1 -29.250 671.750 -28.750 672.250
p metal2 -29.600 671.400 -28.400 672.600
p metal3 -29.600 671.400 -28.400 672.600
p via2 -29.250 671.750 -28.750 672.250
p metal3 -29.600 671.400 -28.400 672.600
p metal4 -29.600 671.400 -28.400 672.600
p via3 -29.250 671.750 -28.750 672.250
p metal3 -40.000 654.200 186.800 655.000
p metal3 -40.000 673.500 186.800 674.300
p metal2 179.640 -30.000 180.440 2.000
p metal2 205.400 -30.000 206.200 2.000
p metal2 231.160 -30.000 231.960 2.000
p metal2 256.920 -30.000 257.720 2.000
p metal2 282.680 -30.000 283.480 2.000
p metal2 308.440 -30.000 309.240 2.000
p metal2 334.200 -30.000 335.000 2.000
p metal2 359.960 -30.000 360.760 2.000
p metal2 385.720 -30.000 386.520 2.000
p metal2 411.480 -30.000 412.280 2.000
box values 648.800um 627.400um 650.000um 628.600um
label {VIN} FreeSans 0.5um 0 0 0 c metal3
port make 1
port class inout
port use signal
box values -32.000um -30.000um -26.000um -28.000um
label {VDD} FreeSans 0.5um 0 0 0 c metal4
port make 2
port class inout
port use power
box values -22.000um -30.000um -16.000um -28.000um
label {VSS} FreeSans 0.5um 0 0 0 c metal4
port make 3
port class inout
port use ground
box values -40.000um 654.200um -38.800um 655.000um
label {VCM} FreeSans 0.5um 0 0 0 c metal3
port make 4
port class inout
port use signal
box values -40.000um 673.500um -38.800um 674.300um
label {VREF} FreeSans 0.5um 0 0 0 c metal3
port make 5
port class inout
port use signal
box values 179.640um -30.000um 180.440um -28.800um
label {clk} FreeSans 0.5um 0 0 0 c metal2
port make 6
port class input
port use signal
box values 205.400um -30.000um 206.200um -28.800um
label {resetn} FreeSans 0.5um 0 0 0 c metal2
port make 7
port class input
port use signal
box values 231.160um -30.000um 231.960um -28.800um
label {gpio_out[0]} FreeSans 0.5um 0 0 0 c metal2
port make 8
port class output
port use signal
box values 256.920um -30.000um 257.720um -28.800um
label {gpio_out[1]} FreeSans 0.5um 0 0 0 c metal2
port make 9
port class output
port use signal
box values 282.680um -30.000um 283.480um -28.800um
label {gpio_out[2]} FreeSans 0.5um 0 0 0 c metal2
port make 10
port class output
port use signal
box values 308.440um -30.000um 309.240um -28.800um
label {gpio_out[3]} FreeSans 0.5um 0 0 0 c metal2
port make 11
port class output
port use signal
box values 334.200um -30.000um 335.000um -28.800um
label {gpio_out[4]} FreeSans 0.5um 0 0 0 c metal2
port make 12
port class output
port use signal
box values 359.960um -30.000um 360.760um -28.800um
label {gpio_out[5]} FreeSans 0.5um 0 0 0 c metal2
port make 13
port class output
port use signal
box values 385.720um -30.000um 386.520um -28.800um
label {gpio_out[6]} FreeSans 0.5um 0 0 0 c metal2
port make 14
port class output
port use signal
box values 411.480um -30.000um 412.280um -28.800um
label {gpio_out[7]} FreeSans 0.5um 0 0 0 c metal2
port make 15
port class output
port use signal
property FIXED_BBOX "-8000 -6000 130000 150440"
select top cell
save rvadc_chip
gds write rvadc_chip.gds
quit -noprompt