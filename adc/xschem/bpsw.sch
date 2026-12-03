v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CDAC bottom-plate switch (Vcm-based): TG to VCM, PMOS to VREF, NMOS to VSS} 0 -700 0 0 0.45 0.45 {}
C {symbols/nfet_06v0.sym} 200 -400 0 0 {name=MTN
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
N 220.0 -430.0 250.0 -430.0 {lab=BP}
C {devices/lab_pin.sym} 250.0 -430.0 0 1 {name=l1 sig_type=std_logic lab=BP}
N 180.0 -400.0 150.0 -400.0 {lab=CM}
C {devices/lab_pin.sym} 150.0 -400.0 0 0 {name=l2 sig_type=std_logic lab=CM}
N 220.0 -370.0 250.0 -370.0 {lab=VCM}
C {devices/lab_pin.sym} 250.0 -370.0 0 1 {name=l3 sig_type=std_logic lab=VCM}
N 220.0 -400.0 250.0 -400.0 {lab=VSS}
C {devices/lab_pin.sym} 250.0 -400.0 0 1 {name=l4 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} 500 -400 0 0 {name=MTP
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
model=pfet_06v0
spiceprefix=X}
N 520.0 -370.0 550.0 -370.0 {lab=BP}
C {devices/lab_pin.sym} 550.0 -370.0 0 1 {name=l5 sig_type=std_logic lab=BP}
N 480.0 -400.0 450.0 -400.0 {lab=CMN}
C {devices/lab_pin.sym} 450.0 -400.0 0 0 {name=l6 sig_type=std_logic lab=CMN}
N 520.0 -430.0 550.0 -430.0 {lab=VCM}
C {devices/lab_pin.sym} 550.0 -430.0 0 1 {name=l7 sig_type=std_logic lab=VCM}
N 520.0 -400.0 550.0 -400.0 {lab=VDD}
C {devices/lab_pin.sym} 550.0 -400.0 0 1 {name=l8 sig_type=std_logic lab=VDD}
C {symbols/pfet_06v0.sym} 200 -200 0 0 {name=MIP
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
N 220.0 -170.0 250.0 -170.0 {lab=CMN}
C {devices/lab_pin.sym} 250.0 -170.0 0 1 {name=l9 sig_type=std_logic lab=CMN}
N 180.0 -200.0 150.0 -200.0 {lab=CM}
C {devices/lab_pin.sym} 150.0 -200.0 0 0 {name=l10 sig_type=std_logic lab=CM}
N 220.0 -230.0 250.0 -230.0 {lab=VDD}
C {devices/lab_pin.sym} 250.0 -230.0 0 1 {name=l11 sig_type=std_logic lab=VDD}
N 220.0 -200.0 250.0 -200.0 {lab=VDD}
C {devices/lab_pin.sym} 250.0 -200.0 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {symbols/nfet_06v0.sym} 500 -200 0 0 {name=MIN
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
N 520.0 -230.0 550.0 -230.0 {lab=CMN}
C {devices/lab_pin.sym} 550.0 -230.0 0 1 {name=l13 sig_type=std_logic lab=CMN}
N 480.0 -200.0 450.0 -200.0 {lab=CM}
C {devices/lab_pin.sym} 450.0 -200.0 0 0 {name=l14 sig_type=std_logic lab=CM}
N 520.0 -170.0 550.0 -170.0 {lab=VSS}
C {devices/lab_pin.sym} 550.0 -170.0 0 1 {name=l15 sig_type=std_logic lab=VSS}
N 520.0 -200.0 550.0 -200.0 {lab=VSS}
C {devices/lab_pin.sym} 550.0 -200.0 0 1 {name=l16 sig_type=std_logic lab=VSS}
C {symbols/pfet_06v0.sym} 800 -500 0 0 {name=MP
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
N 820.0 -470.0 850.0 -470.0 {lab=BP}
C {devices/lab_pin.sym} 850.0 -470.0 0 1 {name=l17 sig_type=std_logic lab=BP}
N 780.0 -500.0 750.0 -500.0 {lab=PG}
C {devices/lab_pin.sym} 750.0 -500.0 0 0 {name=l18 sig_type=std_logic lab=PG}
N 820.0 -530.0 850.0 -530.0 {lab=VREF}
C {devices/lab_pin.sym} 850.0 -530.0 0 1 {name=l19 sig_type=std_logic lab=VREF}
N 820.0 -500.0 850.0 -500.0 {lab=VDD}
C {devices/lab_pin.sym} 850.0 -500.0 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {symbols/nfet_06v0.sym} 800 -250 0 0 {name=MN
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
N 820.0 -280.0 850.0 -280.0 {lab=BP}
C {devices/lab_pin.sym} 850.0 -280.0 0 1 {name=l21 sig_type=std_logic lab=BP}
N 780.0 -250.0 750.0 -250.0 {lab=NG}
C {devices/lab_pin.sym} 750.0 -250.0 0 0 {name=l22 sig_type=std_logic lab=NG}
N 820.0 -220.0 850.0 -220.0 {lab=VSS}
C {devices/lab_pin.sym} 850.0 -220.0 0 1 {name=l23 sig_type=std_logic lab=VSS}
N 820.0 -250.0 850.0 -250.0 {lab=VSS}
C {devices/lab_pin.sym} 850.0 -250.0 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {devices/ipin.sym} -300 -600 0 0 {name=p25 lab=CM}
C {devices/ipin.sym} -300 -560 0 0 {name=p26 lab=PG}
C {devices/ipin.sym} -300 -520 0 0 {name=p27 lab=NG}
C {devices/iopin.sym} -300 -480 0 1 {name=p28 lab=VCM}
C {devices/iopin.sym} -300 -440 0 1 {name=p29 lab=VREF}
C {devices/iopin.sym} -300 -400 0 1 {name=p30 lab=BP}
C {devices/iopin.sym} -300 -360 0 1 {name=p31 lab=VDD}
C {devices/iopin.sym} -300 -320 0 1 {name=p32 lab=VSS}
