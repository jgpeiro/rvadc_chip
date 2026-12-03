v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {8-bit SAR ADC core (Vcm-based switching): 128-unit MIM CDAC (5x5 um units), top-plate input switch, StrongARM comparator} 0 -1500 0 0 0.5 0.5 {}
C {bpsw.sym} 150 -900 0 0 {name=XSW0}
N 60.0 -920.0 30.0 -920.0 {lab=CM0}
C {devices/lab_pin.sym} 30.0 -920.0 0 0 {name=l1 sig_type=std_logic lab=CM0}
N 60.0 -900.0 30.0 -900.0 {lab=PG0}
C {devices/lab_pin.sym} 30.0 -900.0 0 0 {name=l2 sig_type=std_logic lab=PG0}
N 60.0 -880.0 30.0 -880.0 {lab=NG0}
C {devices/lab_pin.sym} 30.0 -880.0 0 0 {name=l3 sig_type=std_logic lab=NG0}
N 240.0 -920.0 270.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 270.0 -920.0 0 1 {name=l4 sig_type=std_logic lab=VCM}
N 240.0 -900.0 270.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 270.0 -900.0 0 1 {name=l5 sig_type=std_logic lab=VREF}
N 240.0 -880.0 270.0 -880.0 {lab=BP0}
C {devices/lab_pin.sym} 270.0 -880.0 0 1 {name=l6 sig_type=std_logic lab=BP0}
N 110.0 -960.0 80.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 80.0 -960.0 0 0 {name=l7 sig_type=std_logic lab=VDD}
N 110.0 -840.0 80.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 80.0 -840.0 0 0 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 150 -1200 0 0 {name=C0
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=1}
N 150.0 -1230.0 150.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 150.0 -1260.0 1 0 {name=l9 sig_type=std_logic lab=X}
N 150.0 -1170.0 150.0 -1140.0 {lab=BP0}
C {devices/lab_pin.sym} 150.0 -1140.0 3 0 {name=l10 sig_type=std_logic lab=BP0}
T {C0: 1 unit} 90 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 570 -900 0 0 {name=XSW1}
N 480.0 -920.0 450.0 -920.0 {lab=CM1}
C {devices/lab_pin.sym} 450.0 -920.0 0 0 {name=l11 sig_type=std_logic lab=CM1}
N 480.0 -900.0 450.0 -900.0 {lab=PG1}
C {devices/lab_pin.sym} 450.0 -900.0 0 0 {name=l12 sig_type=std_logic lab=PG1}
N 480.0 -880.0 450.0 -880.0 {lab=NG1}
C {devices/lab_pin.sym} 450.0 -880.0 0 0 {name=l13 sig_type=std_logic lab=NG1}
N 660.0 -920.0 690.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 690.0 -920.0 0 1 {name=l14 sig_type=std_logic lab=VCM}
N 660.0 -900.0 690.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 690.0 -900.0 0 1 {name=l15 sig_type=std_logic lab=VREF}
N 660.0 -880.0 690.0 -880.0 {lab=BP1}
C {devices/lab_pin.sym} 690.0 -880.0 0 1 {name=l16 sig_type=std_logic lab=BP1}
N 530.0 -960.0 500.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 500.0 -960.0 0 0 {name=l17 sig_type=std_logic lab=VDD}
N 530.0 -840.0 500.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 500.0 -840.0 0 0 {name=l18 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 570 -1200 0 0 {name=C1
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=2}
N 570.0 -1230.0 570.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 570.0 -1260.0 1 0 {name=l19 sig_type=std_logic lab=X}
N 570.0 -1170.0 570.0 -1140.0 {lab=BP1}
C {devices/lab_pin.sym} 570.0 -1140.0 3 0 {name=l20 sig_type=std_logic lab=BP1}
T {C1: 2 units} 510 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 990 -900 0 0 {name=XSW2}
N 900.0 -920.0 870.0 -920.0 {lab=CM2}
C {devices/lab_pin.sym} 870.0 -920.0 0 0 {name=l21 sig_type=std_logic lab=CM2}
N 900.0 -900.0 870.0 -900.0 {lab=PG2}
C {devices/lab_pin.sym} 870.0 -900.0 0 0 {name=l22 sig_type=std_logic lab=PG2}
N 900.0 -880.0 870.0 -880.0 {lab=NG2}
C {devices/lab_pin.sym} 870.0 -880.0 0 0 {name=l23 sig_type=std_logic lab=NG2}
N 1080.0 -920.0 1110.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 1110.0 -920.0 0 1 {name=l24 sig_type=std_logic lab=VCM}
N 1080.0 -900.0 1110.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 1110.0 -900.0 0 1 {name=l25 sig_type=std_logic lab=VREF}
N 1080.0 -880.0 1110.0 -880.0 {lab=BP2}
C {devices/lab_pin.sym} 1110.0 -880.0 0 1 {name=l26 sig_type=std_logic lab=BP2}
N 950.0 -960.0 920.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 920.0 -960.0 0 0 {name=l27 sig_type=std_logic lab=VDD}
N 950.0 -840.0 920.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 920.0 -840.0 0 0 {name=l28 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 990 -1200 0 0 {name=C2
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=4}
N 990.0 -1230.0 990.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 990.0 -1260.0 1 0 {name=l29 sig_type=std_logic lab=X}
N 990.0 -1170.0 990.0 -1140.0 {lab=BP2}
C {devices/lab_pin.sym} 990.0 -1140.0 3 0 {name=l30 sig_type=std_logic lab=BP2}
T {C2: 4 units} 930 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 1410 -900 0 0 {name=XSW3}
N 1320.0 -920.0 1290.0 -920.0 {lab=CM3}
C {devices/lab_pin.sym} 1290.0 -920.0 0 0 {name=l31 sig_type=std_logic lab=CM3}
N 1320.0 -900.0 1290.0 -900.0 {lab=PG3}
C {devices/lab_pin.sym} 1290.0 -900.0 0 0 {name=l32 sig_type=std_logic lab=PG3}
N 1320.0 -880.0 1290.0 -880.0 {lab=NG3}
C {devices/lab_pin.sym} 1290.0 -880.0 0 0 {name=l33 sig_type=std_logic lab=NG3}
N 1500.0 -920.0 1530.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 1530.0 -920.0 0 1 {name=l34 sig_type=std_logic lab=VCM}
N 1500.0 -900.0 1530.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 1530.0 -900.0 0 1 {name=l35 sig_type=std_logic lab=VREF}
N 1500.0 -880.0 1530.0 -880.0 {lab=BP3}
C {devices/lab_pin.sym} 1530.0 -880.0 0 1 {name=l36 sig_type=std_logic lab=BP3}
N 1370.0 -960.0 1340.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 1340.0 -960.0 0 0 {name=l37 sig_type=std_logic lab=VDD}
N 1370.0 -840.0 1340.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 1340.0 -840.0 0 0 {name=l38 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1410 -1200 0 0 {name=C3
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=8}
N 1410.0 -1230.0 1410.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 1410.0 -1260.0 1 0 {name=l39 sig_type=std_logic lab=X}
N 1410.0 -1170.0 1410.0 -1140.0 {lab=BP3}
C {devices/lab_pin.sym} 1410.0 -1140.0 3 0 {name=l40 sig_type=std_logic lab=BP3}
T {C3: 8 units} 1350 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 1830 -900 0 0 {name=XSW4}
N 1740.0 -920.0 1710.0 -920.0 {lab=CM4}
C {devices/lab_pin.sym} 1710.0 -920.0 0 0 {name=l41 sig_type=std_logic lab=CM4}
N 1740.0 -900.0 1710.0 -900.0 {lab=PG4}
C {devices/lab_pin.sym} 1710.0 -900.0 0 0 {name=l42 sig_type=std_logic lab=PG4}
N 1740.0 -880.0 1710.0 -880.0 {lab=NG4}
C {devices/lab_pin.sym} 1710.0 -880.0 0 0 {name=l43 sig_type=std_logic lab=NG4}
N 1920.0 -920.0 1950.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 1950.0 -920.0 0 1 {name=l44 sig_type=std_logic lab=VCM}
N 1920.0 -900.0 1950.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 1950.0 -900.0 0 1 {name=l45 sig_type=std_logic lab=VREF}
N 1920.0 -880.0 1950.0 -880.0 {lab=BP4}
C {devices/lab_pin.sym} 1950.0 -880.0 0 1 {name=l46 sig_type=std_logic lab=BP4}
N 1790.0 -960.0 1760.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 1760.0 -960.0 0 0 {name=l47 sig_type=std_logic lab=VDD}
N 1790.0 -840.0 1760.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 1760.0 -840.0 0 0 {name=l48 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 1830 -1200 0 0 {name=C4
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=16}
N 1830.0 -1230.0 1830.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 1830.0 -1260.0 1 0 {name=l49 sig_type=std_logic lab=X}
N 1830.0 -1170.0 1830.0 -1140.0 {lab=BP4}
C {devices/lab_pin.sym} 1830.0 -1140.0 3 0 {name=l50 sig_type=std_logic lab=BP4}
T {C4: 16 units} 1770 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 2250 -900 0 0 {name=XSW5}
N 2160.0 -920.0 2130.0 -920.0 {lab=CM5}
C {devices/lab_pin.sym} 2130.0 -920.0 0 0 {name=l51 sig_type=std_logic lab=CM5}
N 2160.0 -900.0 2130.0 -900.0 {lab=PG5}
C {devices/lab_pin.sym} 2130.0 -900.0 0 0 {name=l52 sig_type=std_logic lab=PG5}
N 2160.0 -880.0 2130.0 -880.0 {lab=NG5}
C {devices/lab_pin.sym} 2130.0 -880.0 0 0 {name=l53 sig_type=std_logic lab=NG5}
N 2340.0 -920.0 2370.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 2370.0 -920.0 0 1 {name=l54 sig_type=std_logic lab=VCM}
N 2340.0 -900.0 2370.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 2370.0 -900.0 0 1 {name=l55 sig_type=std_logic lab=VREF}
N 2340.0 -880.0 2370.0 -880.0 {lab=BP5}
C {devices/lab_pin.sym} 2370.0 -880.0 0 1 {name=l56 sig_type=std_logic lab=BP5}
N 2210.0 -960.0 2180.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 2180.0 -960.0 0 0 {name=l57 sig_type=std_logic lab=VDD}
N 2210.0 -840.0 2180.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 2180.0 -840.0 0 0 {name=l58 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 2250 -1200 0 0 {name=C5
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=32}
N 2250.0 -1230.0 2250.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 2250.0 -1260.0 1 0 {name=l59 sig_type=std_logic lab=X}
N 2250.0 -1170.0 2250.0 -1140.0 {lab=BP5}
C {devices/lab_pin.sym} 2250.0 -1140.0 3 0 {name=l60 sig_type=std_logic lab=BP5}
T {C5: 32 units} 2190 -1340 0 0 0.3 0.3 {}
C {bpsw.sym} 2670 -900 0 0 {name=XSW6}
N 2580.0 -920.0 2550.0 -920.0 {lab=CM6}
C {devices/lab_pin.sym} 2550.0 -920.0 0 0 {name=l61 sig_type=std_logic lab=CM6}
N 2580.0 -900.0 2550.0 -900.0 {lab=PG6}
C {devices/lab_pin.sym} 2550.0 -900.0 0 0 {name=l62 sig_type=std_logic lab=PG6}
N 2580.0 -880.0 2550.0 -880.0 {lab=NG6}
C {devices/lab_pin.sym} 2550.0 -880.0 0 0 {name=l63 sig_type=std_logic lab=NG6}
N 2760.0 -920.0 2790.0 -920.0 {lab=VCM}
C {devices/lab_pin.sym} 2790.0 -920.0 0 1 {name=l64 sig_type=std_logic lab=VCM}
N 2760.0 -900.0 2790.0 -900.0 {lab=VREF}
C {devices/lab_pin.sym} 2790.0 -900.0 0 1 {name=l65 sig_type=std_logic lab=VREF}
N 2760.0 -880.0 2790.0 -880.0 {lab=BP6}
C {devices/lab_pin.sym} 2790.0 -880.0 0 1 {name=l66 sig_type=std_logic lab=BP6}
N 2630.0 -960.0 2600.0 -960.0 {lab=VDD}
C {devices/lab_pin.sym} 2600.0 -960.0 0 0 {name=l67 sig_type=std_logic lab=VDD}
N 2630.0 -840.0 2600.0 -840.0 {lab=VSS}
C {devices/lab_pin.sym} 2600.0 -840.0 0 0 {name=l68 sig_type=std_logic lab=VSS}
C {symbols/cap_mim_2f0fF.sym} 2670 -1200 0 0 {name=C6
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=64}
N 2670.0 -1230.0 2670.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 2670.0 -1260.0 1 0 {name=l69 sig_type=std_logic lab=X}
N 2670.0 -1170.0 2670.0 -1140.0 {lab=BP6}
C {devices/lab_pin.sym} 2670.0 -1140.0 3 0 {name=l70 sig_type=std_logic lab=BP6}
T {C6: 64 units} 2610 -1340 0 0 0.3 0.3 {}
C {symbols/cap_mim_2f0fF.sym} 3090 -1200 0 0 {name=CD
W=5e-6
L=5e-6
model=cap_mim_2f0_m4m5_noshield
spiceprefix=X
m=1}
N 3090.0 -1230.0 3090.0 -1260.0 {lab=X}
C {devices/lab_pin.sym} 3090.0 -1260.0 1 0 {name=l71 sig_type=std_logic lab=X}
N 3090.0 -1170.0 3090.0 -1140.0 {lab=VCM}
C {devices/lab_pin.sym} 3090.0 -1140.0 3 0 {name=l72 sig_type=std_logic lab=VCM}
T {dummy: 1 unit @VCM} 3010 -1340 0 0 0.3 0.3 {}
C {symbols/nfet_06v0.sym} 300 -450 0 0 {name=MSN
L=0.7u
W=4u
nf=1
mult=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0
spiceprefix=X}
N 320.0 -480.0 350.0 -480.0 {lab=X}
C {devices/lab_pin.sym} 350.0 -480.0 0 1 {name=l73 sig_type=std_logic lab=X}
N 280.0 -450.0 250.0 -450.0 {lab=SAMP}
C {devices/lab_pin.sym} 250.0 -450.0 0 0 {name=l74 sig_type=std_logic lab=SAMP}
N 320.0 -420.0 350.0 -420.0 {lab=VIN}
C {devices/lab_pin.sym} 350.0 -420.0 0 1 {name=l75 sig_type=std_logic lab=VIN}
N 320.0 -450.0 350.0 -450.0 {lab=VSS}
C {devices/lab_pin.sym} 350.0 -450.0 0 1 {name=l76 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} 650 -450 0 0 {name=MSP
L=0.7u
W=8u
nf=1
mult=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X}
N 670.0 -420.0 700.0 -420.0 {lab=X}
C {devices/lab_pin.sym} 700.0 -420.0 0 1 {name=l77 sig_type=std_logic lab=X}
N 630.0 -450.0 600.0 -450.0 {lab=SAMPN}
C {devices/lab_pin.sym} 600.0 -450.0 0 0 {name=l78 sig_type=std_logic lab=SAMPN}
N 670.0 -480.0 700.0 -480.0 {lab=VIN}
C {devices/lab_pin.sym} 700.0 -480.0 0 1 {name=l79 sig_type=std_logic lab=VIN}
N 670.0 -450.0 700.0 -450.0 {lab=VDD}
C {devices/lab_pin.sym} 700.0 -450.0 0 1 {name=l80 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 1000 -450 0 0 {name=MSIP
L=0.7u
W=2u
nf=1
mult=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=pfet_06v0
spiceprefix=X}
N 1020.0 -420.0 1050.0 -420.0 {lab=SAMPN}
C {devices/lab_pin.sym} 1050.0 -420.0 0 1 {name=l81 sig_type=std_logic lab=SAMPN}
N 980.0 -450.0 950.0 -450.0 {lab=SAMP}
C {devices/lab_pin.sym} 950.0 -450.0 0 0 {name=l82 sig_type=std_logic lab=SAMP}
N 1020.0 -480.0 1050.0 -480.0 {lab=VDD}
C {devices/lab_pin.sym} 1050.0 -480.0 0 1 {name=l83 sig_type=std_logic lab=VDD}
N 1020.0 -450.0 1050.0 -450.0 {lab=VDD}
C {devices/lab_pin.sym} 1050.0 -450.0 0 1 {name=l84 sig_type=std_logic lab=VDD}
C {symbols/nfet_06v0.sym} 1350 -450 0 0 {name=MSIN
L=0.7u
W=1u
nf=1
mult=1
m=1
ad="'int((nf+1)/2) * W/nf * 0.18u'"
pd="'2*int((nf+1)/2) * (W/nf + 0.18u)'"
as="'int((nf+2)/2) * W/nf * 0.18u'"
ps="'2*int((nf+2)/2) * (W/nf + 0.18u)'"
nrd="'0.18u / W'" nrs="'0.18u / W'"
sa=0 sb=0 sd=0
model=nfet_06v0
spiceprefix=X}
N 1370.0 -480.0 1400.0 -480.0 {lab=SAMPN}
C {devices/lab_pin.sym} 1400.0 -480.0 0 1 {name=l85 sig_type=std_logic lab=SAMPN}
N 1330.0 -450.0 1300.0 -450.0 {lab=SAMP}
C {devices/lab_pin.sym} 1300.0 -450.0 0 0 {name=l86 sig_type=std_logic lab=SAMP}
N 1370.0 -420.0 1400.0 -420.0 {lab=VSS}
C {devices/lab_pin.sym} 1400.0 -420.0 0 1 {name=l87 sig_type=std_logic lab=VSS}
N 1370.0 -450.0 1400.0 -450.0 {lab=VSS}
C {devices/lab_pin.sym} 1400.0 -450.0 0 1 {name=l88 sig_type=std_logic lab=VSS}
T {top-plate input switch (TG) + inverter} 300 -600 0 0 0.3 0.3 {}
C {sa_comp.sym} 1900 -450 0 0 {name=XCMP}
N 1810.0 -470.0 1780.0 -470.0 {lab=X}
C {devices/lab_pin.sym} 1780.0 -470.0 0 0 {name=l89 sig_type=std_logic lab=X}
N 1810.0 -450.0 1780.0 -450.0 {lab=VCM}
C {devices/lab_pin.sym} 1780.0 -450.0 0 0 {name=l90 sig_type=std_logic lab=VCM}
N 1810.0 -430.0 1780.0 -430.0 {lab=COMP_CLK}
C {devices/lab_pin.sym} 1780.0 -430.0 0 0 {name=l91 sig_type=std_logic lab=COMP_CLK}
N 1990.0 -470.0 2020.0 -470.0 {lab=COMP_P}
C {devices/lab_pin.sym} 2020.0 -470.0 0 1 {name=l92 sig_type=std_logic lab=COMP_P}
N 1990.0 -450.0 2020.0 -450.0 {lab=COMP_N}
C {devices/lab_pin.sym} 2020.0 -450.0 0 1 {name=l93 sig_type=std_logic lab=COMP_N}
N 1860.0 -510.0 1830.0 -510.0 {lab=VDD}
C {devices/lab_pin.sym} 1830.0 -510.0 0 0 {name=l94 sig_type=std_logic lab=VDD}
N 1860.0 -390.0 1830.0 -390.0 {lab=VSS}
C {devices/lab_pin.sym} 1830.0 -390.0 0 0 {name=l95 sig_type=std_logic lab=VSS}
C {devices/iopin.sym} 2500 -600 0 1 {name=p96 lab=VIN}
C {devices/iopin.sym} 2500 -560 0 1 {name=p97 lab=VREF}
C {devices/iopin.sym} 2500 -520 0 1 {name=p98 lab=VCM}
C {devices/ipin.sym} 2500 -480 0 0 {name=p99 lab=SAMP}
C {devices/ipin.sym} 2500 -440 0 0 {name=p100 lab=CM0}
C {devices/ipin.sym} 2500 -400 0 0 {name=p101 lab=CM1}
C {devices/ipin.sym} 2500 -360 0 0 {name=p102 lab=CM2}
C {devices/ipin.sym} 2500 -320 0 0 {name=p103 lab=CM3}
C {devices/ipin.sym} 2500 -280 0 0 {name=p104 lab=CM4}
C {devices/ipin.sym} 2500 -240 0 0 {name=p105 lab=CM5}
C {devices/ipin.sym} 2680 -600 0 0 {name=p106 lab=CM6}
C {devices/ipin.sym} 2680 -560 0 0 {name=p107 lab=PG0}
C {devices/ipin.sym} 2680 -520 0 0 {name=p108 lab=PG1}
C {devices/ipin.sym} 2680 -480 0 0 {name=p109 lab=PG2}
C {devices/ipin.sym} 2680 -440 0 0 {name=p110 lab=PG3}
C {devices/ipin.sym} 2680 -400 0 0 {name=p111 lab=PG4}
C {devices/ipin.sym} 2680 -360 0 0 {name=p112 lab=PG5}
C {devices/ipin.sym} 2680 -320 0 0 {name=p113 lab=PG6}
C {devices/ipin.sym} 2680 -280 0 0 {name=p114 lab=NG0}
C {devices/ipin.sym} 2680 -240 0 0 {name=p115 lab=NG1}
C {devices/ipin.sym} 2860 -600 0 0 {name=p116 lab=NG2}
C {devices/ipin.sym} 2860 -560 0 0 {name=p117 lab=NG3}
C {devices/ipin.sym} 2860 -520 0 0 {name=p118 lab=NG4}
C {devices/ipin.sym} 2860 -480 0 0 {name=p119 lab=NG5}
C {devices/ipin.sym} 2860 -440 0 0 {name=p120 lab=NG6}
C {devices/ipin.sym} 2860 -400 0 0 {name=p121 lab=COMP_CLK}
C {devices/opin.sym} 2860 -360 0 0 {name=p122 lab=COMP_P}
C {devices/opin.sym} 2860 -320 0 0 {name=p123 lab=COMP_N}
C {devices/iopin.sym} 2860 -280 0 1 {name=p124 lab=VDD}
C {devices/iopin.sym} 2860 -240 0 1 {name=p125 lab=VSS}
