"""Analog-on-top integration of the mixed-signal chip 'rvadc_chip' in Magic:
   soc_dig (hardened PicoRV32 SoC, from GDS) at the origin, adc_core macro above it with its
   control pins vertically aligned to the digital block's top-edge pins (straight Metal2 wires),
   chip power rails on the left, analog pins (VIN, VCM, VREF) and digital pins on the chip edge."""
import json
D = json.load(open('/home/claude/soc/dig/pnr/dig_pins.json'))
A = json.load(open('/home/claude/soc/adc/mag/adc_core_pins.json'))
MX, DH, DW = D['MX'], D['DH'], D['DW']
CH = 20.0                                  # channel between digital top edge and macro bottom edge
MY = DH + CH - A['YBOT']                   # macro origin y (its bottom edge sits at DH+CH)
YM0 = DH + CH
CX0, CX1, CY0 = -40.0, DW + 30.0, -30.0    # chip boundary
CY1 = MY + A['YTOP'] + 10
out, labels = [], []
def P(l, x1, y1, x2, y2): out.append(f"p {l} {min(x1,x2):.3f} {min(y1,y2):.3f} {max(x1,x2):.3f} {max(y1,y2):.3f}")
def via(kind, x, y, lo, hi, c=0.5, pad=0.8):
    P(lo, x-pad/2, y-pad/2, x+pad/2, y+pad/2); P(hi, x-pad/2, y-pad/2, x+pad/2, y+pad/2); P(kind, x-c/2, y-c/2, x+c/2, y+c/2)
def stack(x, y, lo, hi, pad=1.2):
    """via stack between metal layers lo..hi (1..5) at x,y"""
    names = {1: 'metal1', 2: 'metal2', 3: 'metal3', 4: 'metal4', 5: 'metal5'}
    for m in range(lo, hi):
        via(f'via{m}', x, y, names[m], names[m+1], c=0.6 if m == 4 else 0.5, pad=pad)
def pin(n, l, x1, y1, x2, y2, cls='inout', use='signal'): labels.append((n, l, x1, y1, x2, y2, cls, use))

# ---- 1. digital <-> ADC control wires (Metal2, straight, with a small jog where the track grid differs)
pins = A['pins']
for dpin, apin in D['map'].items():
    xd = D['pinx'][dpin]; xa = MX + pins[apin][0]
    P('metal2', min(xd, xa) - 0.4, DH - 2.0, max(xd, xa) + 0.4, YM0 + 0.8)
# ---- 2. VIN: macro bottom pin -> Metal3 -> right chip edge
xv = MX + pins['VIN'][0]; yv = DH + 8.0
P('metal2', xv-0.4, yv-0.4, xv+0.4, YM0 + 0.8); via('via2', xv, yv, 'metal2', 'metal3')
P('metal3', xv-0.4, yv-0.6, CX1, yv+0.6); pin('VIN', 'metal3', CX1-1.2, yv-0.6, CX1, yv+0.6)
# ---- 3. chip power rails (Metal4, left of the digital block)
VDDX, VSSX = (-32.0, -26.0), (-22.0, -16.0)
P('metal4', VDDX[0], CY0, VDDX[1], CY1); P('metal4', VSSX[0], CY0, VSSX[1], CY1)
pin('VDD', 'metal4', VDDX[0], CY0, VDDX[1], CY0+2, 'inout', 'power'); pin('VSS', 'metal4', VSSX[0], CY0, VSSX[1], CY0+2, 'inout', 'ground')
# digital ring: VDD Metal4 left side centred x=24.0, VSS left side x=20.7 (from DEF) -> Metal5 jumpers
for yj in (120.0, 310.0, 500.0):
    P('metal5', VDDX[0]+1, yj-0.8, 24.8, yj+0.8); stack((VDDX[0]+VDDX[1])/2, yj, 4, 5); via('via4', 24.0, yj, 'metal4', 'metal5', c=0.6, pad=1.2)
    y2 = yj + 20
    P('metal5', VSSX[0]+1, y2-0.8, 21.5, y2+0.8); stack((VSSX[0]+VSSX[1])/2, y2, 4, 5); via('via4', 20.7, y2, 'metal4', 'metal5', c=0.6, pad=1.2)
# ADC macro rails (Metal1 at its left edge: VSS y=0..1, VDD y=15.5..16.5 in macro coords) -> chip rails
xl = MX - 4.0
P('metal1', (VSSX[0]+VSSX[1])/2 - 0.6, MY + 0.0, xl + 0.5, MY + 1.0); stack((VSSX[0]+VSSX[1])/2, MY + 0.5, 1, 4)
P('metal1', (VDDX[0]+VDDX[1])/2 - 0.6, MY + 15.5, xl + 0.5, MY + 16.5); stack((VDDX[0]+VDDX[1])/2, MY + 16.0, 1, 4)
# ---- 4. VCM / VREF (Metal3 from the macro's left edge to the chip edge)
for n in ('VCM', 'VREF'):
    x, y, l = pins[n]
    P('metal3', CX0, MY + y - 0.4, MX + x + 0.4, MY + y + 0.4); pin(n, 'metal3', CX0, MY+y-0.4, CX0+1.2, MY+y+0.4)
# ---- 5. digital pins on the bottom edge -> chip edge
for n in ['clk', 'resetn'] + [f'gpio_out[{i}]' for i in range(8)]:
    x = D['pinx'][n]
    P('metal2', x-0.4, CY0, x+0.4, 2.0); pin(n, 'metal2', x-0.4, CY0, x+0.4, CY0+1.2, 'input' if n in ('clk', 'resetn') else 'output')

hdr = ["proc p {layer x1 y1 x2 y2} { box values ${x1}um ${y1}um ${x2}um ${y2}um; paint $layer }",
       "gds readonly true", "gds rescale false", "gds read /home/claude/soc/dig/pnr/soc_dig.gds",
       "load adc_core", "load rvadc_chip -force", "snap internal",
       "box values 0um 0um 0um 0um", "getcell soc_dig child 0 0", "identify XDIG",
       f"box values {MX}um {MY}um {MX}um {MY}um", "getcell adc_core child 0 0", "identify XADC"]
tail = []
for i, (n, l, x1, y1, x2, y2, cls, use) in enumerate(labels, 1):
    tail += [f"box values {x1:.3f}um {y1:.3f}um {x2:.3f}um {y2:.3f}um", f"label {{{n}}} FreeSans 0.5um 0 0 0 c {l}",
             f"port make {i}", f"port class {cls}", f"port use {use}"]
tail += [f'property FIXED_BBOX "{int(CX0*200)} {int(CY0*200)} {int(CX1*200)} {int(CY1*200)}"',
         "select top cell", "save rvadc_chip", "gds write rvadc_chip.gds", "quit -noprompt"]
open('top_draw.tcl', 'w').write('\n'.join(hdr + out + tail))
json.dump(dict(MX=MX, MY=MY, CX0=CX0, CX1=CX1, CY0=CY0, CY1=CY1), open('top_geom.json', 'w'))
print(f"chip {CX1-CX0:.0f} x {CY1-CY0:.0f} um, macro origin ({MX},{MY})")
