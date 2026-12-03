v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {StrongARM latch comparator + output inverters (GF180 5 V)} 0 -900 0 0 0.5 0.5 {}
C {symbols/nfet_06v0.sym} 400 -200 0 0 {name=M0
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
N 420.0 -230.0 450.0 -230.0 {lab=tail}
C {devices/lab_pin.sym} 450.0 -230.0 0 1 {name=l1 sig_type=std_logic lab=tail}
N 380.0 -200.0 350.0 -200.0 {lab=CLK}
C {devices/lab_pin.sym} 350.0 -200.0 0 0 {name=l2 sig_type=std_logic lab=CLK}
N 420.0 -170.0 450.0 -170.0 {lab=VSS}
C {devices/lab_pin.sym} 450.0 -170.0 0 1 {name=l3 sig_type=std_logic lab=VSS}
N 420.0 -200.0 450.0 -200.0 {lab=VSS}
C {devices/lab_pin.sym} 450.0 -200.0 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/nfet_06v0.sym} 250 -350 0 0 {name=M1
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
N 270.0 -380.0 300.0 -380.0 {lab=dip}
C {devices/lab_pin.sym} 300.0 -380.0 0 1 {name=l5 sig_type=std_logic lab=dip}
N 230.0 -350.0 200.0 -350.0 {lab=INP}
C {devices/lab_pin.sym} 200.0 -350.0 0 0 {name=l6 sig_type=std_logic lab=INP}
N 270.0 -320.0 300.0 -320.0 {lab=tail}
C {devices/lab_pin.sym} 300.0 -320.0 0 1 {name=l7 sig_type=std_logic lab=tail}
N 270.0 -350.0 300.0 -350.0 {lab=VSS}
C {devices/lab_pin.sym} 300.0 -350.0 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {symbols/nfet_06v0.sym} 550 -350 0 0 {name=M2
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
N 570.0 -380.0 600.0 -380.0 {lab=din}
C {devices/lab_pin.sym} 600.0 -380.0 0 1 {name=l9 sig_type=std_logic lab=din}
N 530.0 -350.0 500.0 -350.0 {lab=INN}
C {devices/lab_pin.sym} 500.0 -350.0 0 0 {name=l10 sig_type=std_logic lab=INN}
N 570.0 -320.0 600.0 -320.0 {lab=tail}
C {devices/lab_pin.sym} 600.0 -320.0 0 1 {name=l11 sig_type=std_logic lab=tail}
N 570.0 -350.0 600.0 -350.0 {lab=VSS}
C {devices/lab_pin.sym} 600.0 -350.0 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {symbols/nfet_06v0.sym} 250 -500 0 0 {name=M3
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
model=nfet_06v0
spiceprefix=X}
N 270.0 -530.0 300.0 -530.0 {lab=outn}
C {devices/lab_pin.sym} 300.0 -530.0 0 1 {name=l13 sig_type=std_logic lab=outn}
N 230.0 -500.0 200.0 -500.0 {lab=outp}
C {devices/lab_pin.sym} 200.0 -500.0 0 0 {name=l14 sig_type=std_logic lab=outp}
N 270.0 -470.0 300.0 -470.0 {lab=dip}
C {devices/lab_pin.sym} 300.0 -470.0 0 1 {name=l15 sig_type=std_logic lab=dip}
N 270.0 -500.0 300.0 -500.0 {lab=VSS}
C {devices/lab_pin.sym} 300.0 -500.0 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/nfet_06v0.sym} 550 -500 0 0 {name=M4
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
model=nfet_06v0
spiceprefix=X}
N 570.0 -530.0 600.0 -530.0 {lab=outp}
C {devices/lab_pin.sym} 600.0 -530.0 0 1 {name=l17 sig_type=std_logic lab=outp}
N 530.0 -500.0 500.0 -500.0 {lab=outn}
C {devices/lab_pin.sym} 500.0 -500.0 0 0 {name=l18 sig_type=std_logic lab=outn}
N 570.0 -470.0 600.0 -470.0 {lab=din}
C {devices/lab_pin.sym} 600.0 -470.0 0 1 {name=l19 sig_type=std_logic lab=din}
N 570.0 -500.0 600.0 -500.0 {lab=VSS}
C {devices/lab_pin.sym} 600.0 -500.0 0 1 {name=l20 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} 250 -650 0 0 {name=M5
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
N 270.0 -620.0 300.0 -620.0 {lab=outn}
C {devices/lab_pin.sym} 300.0 -620.0 0 1 {name=l21 sig_type=std_logic lab=outn}
N 230.0 -650.0 200.0 -650.0 {lab=outp}
C {devices/lab_pin.sym} 200.0 -650.0 0 0 {name=l22 sig_type=std_logic lab=outp}
N 270.0 -680.0 300.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 300.0 -680.0 0 1 {name=l23 sig_type=std_logic lab=VDD}
N 270.0 -650.0 300.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 300.0 -650.0 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 550 -650 0 0 {name=M6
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
N 570.0 -620.0 600.0 -620.0 {lab=outp}
C {devices/lab_pin.sym} 600.0 -620.0 0 1 {name=l25 sig_type=std_logic lab=outp}
N 530.0 -650.0 500.0 -650.0 {lab=outn}
C {devices/lab_pin.sym} 500.0 -650.0 0 0 {name=l26 sig_type=std_logic lab=outn}
N 570.0 -680.0 600.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 600.0 -680.0 0 1 {name=l27 sig_type=std_logic lab=VDD}
N 570.0 -650.0 600.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 600.0 -650.0 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 0 -650 0 0 {name=M7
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
model=pfet_06v0
spiceprefix=X}
N 20.0 -620.0 50.0 -620.0 {lab=outn}
C {devices/lab_pin.sym} 50.0 -620.0 0 1 {name=l29 sig_type=std_logic lab=outn}
N -20.0 -650.0 -50.0 -650.0 {lab=CLK}
C {devices/lab_pin.sym} -50.0 -650.0 0 0 {name=l30 sig_type=std_logic lab=CLK}
N 20.0 -680.0 50.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 50.0 -680.0 0 1 {name=l31 sig_type=std_logic lab=VDD}
N 20.0 -650.0 50.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 50.0 -650.0 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 800 -650 0 0 {name=M8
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
model=pfet_06v0
spiceprefix=X}
N 820.0 -620.0 850.0 -620.0 {lab=outp}
C {devices/lab_pin.sym} 850.0 -620.0 0 1 {name=l33 sig_type=std_logic lab=outp}
N 780.0 -650.0 750.0 -650.0 {lab=CLK}
C {devices/lab_pin.sym} 750.0 -650.0 0 0 {name=l34 sig_type=std_logic lab=CLK}
N 820.0 -680.0 850.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 850.0 -680.0 0 1 {name=l35 sig_type=std_logic lab=VDD}
N 820.0 -650.0 850.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 850.0 -650.0 0 1 {name=l36 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 0 -400 0 0 {name=M9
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
model=pfet_06v0
spiceprefix=X}
N 20.0 -370.0 50.0 -370.0 {lab=dip}
C {devices/lab_pin.sym} 50.0 -370.0 0 1 {name=l37 sig_type=std_logic lab=dip}
N -20.0 -400.0 -50.0 -400.0 {lab=CLK}
C {devices/lab_pin.sym} -50.0 -400.0 0 0 {name=l38 sig_type=std_logic lab=CLK}
N 20.0 -430.0 50.0 -430.0 {lab=VDD}
C {devices/lab_pin.sym} 50.0 -430.0 0 1 {name=l39 sig_type=std_logic lab=VDD}
N 20.0 -400.0 50.0 -400.0 {lab=VDD}
C {devices/lab_pin.sym} 50.0 -400.0 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 800 -400 0 0 {name=M10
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
model=pfet_06v0
spiceprefix=X}
N 820.0 -370.0 850.0 -370.0 {lab=din}
C {devices/lab_pin.sym} 850.0 -370.0 0 1 {name=l41 sig_type=std_logic lab=din}
N 780.0 -400.0 750.0 -400.0 {lab=CLK}
C {devices/lab_pin.sym} 750.0 -400.0 0 0 {name=l42 sig_type=std_logic lab=CLK}
N 820.0 -430.0 850.0 -430.0 {lab=VDD}
C {devices/lab_pin.sym} 850.0 -430.0 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 820.0 -400.0 850.0 -400.0 {lab=VDD}
C {devices/lab_pin.sym} 850.0 -400.0 0 1 {name=l44 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 1100 -650 0 0 {name=M11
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
N 1120.0 -620.0 1150.0 -620.0 {lab=COMP_P}
C {devices/lab_pin.sym} 1150.0 -620.0 0 1 {name=l45 sig_type=std_logic lab=COMP_P}
N 1080.0 -650.0 1050.0 -650.0 {lab=outn}
C {devices/lab_pin.sym} 1050.0 -650.0 0 0 {name=l46 sig_type=std_logic lab=outn}
N 1120.0 -680.0 1150.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 1150.0 -680.0 0 1 {name=l47 sig_type=std_logic lab=VDD}
N 1120.0 -650.0 1150.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 1150.0 -650.0 0 1 {name=l48 sig_type=std_logic lab=VDD}
C {symbols/nfet_06v0.sym} 1100 -450 0 0 {name=M12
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
N 1120.0 -480.0 1150.0 -480.0 {lab=COMP_P}
C {devices/lab_pin.sym} 1150.0 -480.0 0 1 {name=l49 sig_type=std_logic lab=COMP_P}
N 1080.0 -450.0 1050.0 -450.0 {lab=outn}
C {devices/lab_pin.sym} 1050.0 -450.0 0 0 {name=l50 sig_type=std_logic lab=outn}
N 1120.0 -420.0 1150.0 -420.0 {lab=VSS}
C {devices/lab_pin.sym} 1150.0 -420.0 0 1 {name=l51 sig_type=std_logic lab=VSS}
N 1120.0 -450.0 1150.0 -450.0 {lab=VSS}
C {devices/lab_pin.sym} 1150.0 -450.0 0 1 {name=l52 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} 1350 -650 0 0 {name=M13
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
N 1370.0 -620.0 1400.0 -620.0 {lab=COMP_N}
C {devices/lab_pin.sym} 1400.0 -620.0 0 1 {name=l53 sig_type=std_logic lab=COMP_N}
N 1330.0 -650.0 1300.0 -650.0 {lab=outp}
C {devices/lab_pin.sym} 1300.0 -650.0 0 0 {name=l54 sig_type=std_logic lab=outp}
N 1370.0 -680.0 1400.0 -680.0 {lab=VDD}
C {devices/lab_pin.sym} 1400.0 -680.0 0 1 {name=l55 sig_type=std_logic lab=VDD}
N 1370.0 -650.0 1400.0 -650.0 {lab=VDD}
C {devices/lab_pin.sym} 1400.0 -650.0 0 1 {name=l56 sig_type=std_logic lab=VDD}
C {symbols/nfet_06v0.sym} 1350 -450 0 0 {name=M14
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
N 1370.0 -480.0 1400.0 -480.0 {lab=COMP_N}
C {devices/lab_pin.sym} 1400.0 -480.0 0 1 {name=l57 sig_type=std_logic lab=COMP_N}
N 1330.0 -450.0 1300.0 -450.0 {lab=outp}
C {devices/lab_pin.sym} 1300.0 -450.0 0 0 {name=l58 sig_type=std_logic lab=outp}
N 1370.0 -420.0 1400.0 -420.0 {lab=VSS}
C {devices/lab_pin.sym} 1400.0 -420.0 0 1 {name=l59 sig_type=std_logic lab=VSS}
N 1370.0 -450.0 1400.0 -450.0 {lab=VSS}
C {devices/lab_pin.sym} 1400.0 -450.0 0 1 {name=l60 sig_type=std_logic lab=VSS}
C {devices/ipin.sym} -300 -800 0 0 {name=p61 lab=INP}
C {devices/ipin.sym} -300 -760 0 0 {name=p62 lab=INN}
C {devices/ipin.sym} -300 -720 0 0 {name=p63 lab=CLK}
C {devices/opin.sym} -300 -680 0 0 {name=p64 lab=COMP_P}
C {devices/opin.sym} -300 -640 0 0 {name=p65 lab=COMP_N}
C {devices/iopin.sym} -300 -600 0 1 {name=p66 lab=VDD}
C {devices/iopin.sym} -300 -560 0 1 {name=p67 lab=VSS}
