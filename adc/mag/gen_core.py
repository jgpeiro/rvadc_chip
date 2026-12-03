"""Assembles the SAR ADC analog macro 'adc_core' in Magic:
   row of cells  [bpsw0..bpsw6][topsw][sa_comp]   (shared rails / VCM / VREF tracks)
   128+1 unit MIM CDAC above the row, bottom plates fanned out to the switch cells,
   top plate X routed to the input switch and the comparator, all control pins on the bottom edge."""
import gen_cells as G
from rowcell import ybot, ytop
out = []
def P(l, x1, y1, x2, y2): out.append(f"p {l} {min(x1,x2):.3f} {min(y1,y2):.3f} {max(x1,x2):.3f} {max(y1,y2):.3f}")
def via(kind, x, y, lo, hi, c=0.5, pad=0.8):
    P(lo, x-pad/2, y-pad/2, x+pad/2, y+pad/2); P(hi, x-pad/2, y-pad/2, x+pad/2, y+pad/2); P(kind, x-c/2, y-c/2, x+c/2, y+c/2)
def vwire(l, x, y1, y2, w=0.8): P(l, x-w/2, y1, x+w/2, y2)
def hwire(l, y, x1, x2, w=0.8): P(l, x1, y-w/2, x2, y+w/2)
labels = []; plain = []
def pin(name, layer, x1, y1, x2, y2, cls='inout', use='signal'):
    labels.append((name, layer, x1, y1, x2, y2, cls, use))

bp, ts, cp = G.bpsw(), G.topsw(), G.sa_comp()
YBOT = -16.0                        # macro bottom edge (digital pins)
place = []                          # (cell, x)
x = 0.0
for k in range(7): place.append(('bpsw', x, f'XSW{k}')); x += bp.W
X_TS = x; place.append(('topsw', x, 'XTS')); x += ts.W
X_CP = x; place.append(('sa_comp', x, 'XCMP')); x += cp.W
ROW_W = x
P('nwell', -1.0, 9.0, ROW_W + 1.0, 17.2)          # well continues past both row ends (tap enclosure)
ex = {c.name: {n: (xx, ye) for n, xx, ye, s in c.exits} for c in (bp, ts, cp)}

# ---------------- digital/analog pins on the bottom edge: extend every bottom exit to YBOT
for k in range(7):
    for n in ('CM', 'NG', 'PG'):
        xx, ye = ex['bpsw'][n]; X0 = k*bp.W + xx
        vwire('metal2', X0, YBOT, ye+0.1); pin(f'{n}{k}', 'metal2', X0-0.4, YBOT, X0+0.4, YBOT+0.8, 'input')
for n, nm in (('SAMP', 'SAMP'), ('VIN', 'VIN')):
    xx, ye = ex['topsw'][n]; X0 = X_TS + xx
    vwire('metal2', X0, YBOT, ye+0.1); pin(nm, 'metal2', X0-0.4, YBOT, X0+0.4, YBOT+0.8, 'input' if nm == 'SAMP' else 'inout')
for n, nm, cls in (('CLK', 'COMP_CLK', 'input'), ('COMP_P', 'COMP_P', 'output'), ('COMP_N', 'COMP_N', 'output')):
    xx, ye = ex['sa_comp'][n]; X0 = X_CP + xx
    vwire('metal2', X0, YBOT, ye+0.1); pin(nm, 'metal2', X0-0.4, YBOT, X0+0.4, YBOT+0.8, cls)

# ---------------- CDAC array
U, SP, GG = 5.0, 0.6, 2.0          # unit size, spacing inside a group, extra gap between groups
PITCH = U + SP
Y_ARR = 41.0                        # bottom of the top plates
groups = [('CD', 1), ('C0', 1), ('C1', 2), ('C2', 4), ('C3', 8), ('C4', 16), ('C5', 32), ('C6', 64)]
gx = {}; xcur = 4.0
for name, n in groups:
    cols = max(1, n // 8); rows = min(n, 8)
    units = [(xcur + c*PITCH, Y_ARR + r*PITCH) for c in range(cols) for r in range(rows)]
    gx[name] = (xcur, xcur + cols*PITCH - SP, rows)
    x0, x1 = xcur, xcur + cols*PITCH - SP
    P('metal4', x0-0.6, Y_ARR-0.6, x1+0.6, Y_ARR + rows*PITCH - SP + 0.6)          # bottom plate
    for (ux, uy) in units:
        P('mimcap', ux, uy, ux+U, uy+U); P('mimcc', ux+0.6, uy+0.6, ux+U-0.6, uy+U-0.6)
    xcur = x1 + SP + GG
ARR_X1 = xcur - SP - GG; ARR_Y1 = Y_ARR + 8*PITCH - SP
P('metal5', 4.0, Y_ARR, ARR_X1, ARR_Y1)                                              # top plate X
plain.append(('X', 'metal5', 10.0, Y_ARR+10, 11.0, Y_ARR+11))

# ---------------- bottom-plate fan-out: switch k (BP exit, metal2) -> metal3 -> metal4 extension of C_k
bp_exit_x, bp_exit_y = ex['bpsw']['BP']
for k in range(7):
    g = f'C{k}'; x0 = gx[g][0]
    xe = x0 - 0.6 + 1.0                       # metal4 extension column (2 um wide) at the group's left edge
    yf = 27.0 + 1.3*k                         # fan-out level for this bit
    xs = k*bp.W + bp_exit_x
    vwire('metal2', xs, bp_exit_y - 0.1, yf); via('via2', xs, yf, 'metal2', 'metal3')
    hwire('metal3', yf, min(xs, xe) - 0.4, max(xs, xe) + 0.4); plain.append((f'BP{k}', 'metal3', xs-0.4, yf-0.4, xs+0.4, yf+0.4))
    via('via3', xe, yf, 'metal3', 'metal4')
    P('metal4', xe-1.0, yf-0.4, xe+1.0, Y_ARR-0.6)
# dummy -> VCM: metal4 down the left side to the VCM track (row bottom track 0), extended left
xcd = gx['CD'][0] - 0.6 + 1.0
P('metal4', xcd-1.0, Y_ARR-0.6, xcd+1.0, 37.0)         # short stub below CD
P('metal4', -4.0, 36.2, xcd+1.0, 37.8)                  # go left
yv = ybot(0)
P('metal4', -4.0, yv-0.4, -2.4, 37.8)                   # down outside the row
via('via3', -3.2, yv, 'metal3', 'metal4'); hwire('metal3', yv, -3.6, 0.5)
# ---------------- top plate X: via4 pad right of the array -> metal4 -> topsw X (top exit) and comparator INP
XT = ARR_X1 + 2.5
P('metal5', ARR_X1 - 1.0, Y_ARR + 2.0, XT + 0.6, Y_ARR + 4.0)
via('via4', XT, Y_ARR + 3.0, 'metal4', 'metal5', c=0.6, pad=1.2)
tsx, tsy = ex['topsw']['X']; XS = X_TS + tsx
YX = 36.0
P('metal4', XT-0.6, YX-0.4, XT+0.6, Y_ARR + 3.6)
via('via3', XT, YX, 'metal3', 'metal4')
XR = ROW_W + 2.0                                          # X trunk right of the comparator
hwire('metal3', YX, min(XS, XT) - 0.4, XR + 0.4)
via('via2', XS, YX, 'metal2', 'metal3'); vwire('metal2', XS, tsy - 0.1, YX)
via('via3', XR, YX, 'metal3', 'metal4'); vwire('metal4', XR, YBOT + 1.6, YX, w=1.0)
ix, iy = ex['sa_comp']['INP']; XI = X_CP + ix
YI = iy - 0.8
via('via3', XR, YI, 'metal3', 'metal4'); hwire('metal3', YI, XI - 0.4, XR + 0.4)
via('via2', XI, YI, 'metal2', 'metal3'); vwire('metal2', XI, YI, iy + 0.1)
# ---------------- analog/power pins on the left edge
pin('VCM', 'metal3', -4.0, yv-0.4, -3.2, yv+0.4); hwire('metal3', yv, -4.0, -3.0)
yr = ytop(0); hwire('metal3', yr, -4.0, 0.5); pin('VREF', 'metal3', -4.0, yr-0.4, -3.2, yr+0.4)
P('metal1', -4.0, 0.0, 0.5, 1.0); pin('VSS', 'metal1', -4.0, 0.0, -3.2, 1.0, 'inout', 'ground')
P('metal1', -4.0, 15.5, 0.5, 16.5); pin('VDD', 'metal1', -4.0, 15.5, -3.2, 16.5, 'inout', 'power')

YTOP = ARR_Y1 + 1.0
hdr = ["proc p {layer x1 y1 x2 y2} { box values ${x1}um ${y1}um ${x2}um ${y2}um; paint $layer }",
       "load adc_core -force", "snap internal"]
for cell, xx, inst in place:
    hdr += [f"box values {xx:.3f}um 0um {xx:.3f}um 0um", f"getcell {cell} child 0 0", f"identify {inst}"]
tail = []
for i, (n, l, x1, y1, x2, y2, cls, use) in enumerate(labels, 1):
    tail += [f"box values {x1:.3f}um {y1:.3f}um {x2:.3f}um {y2:.3f}um", f"label {n} FreeSans 0.4um 0 0 0 c {l}",
             f"port make {i}", f"port class {cls}", f"port use {use}"]
for n, l, x1, y1, x2, y2 in plain:
    tail += [f"box values {x1:.3f}um {y1:.3f}um {x2:.3f}um {y2:.3f}um", f"label {n} FreeSans 0.4um 0 0 0 c {l}"]
tail += [f'property MASKHINTS_DUALGATE "{int(-5*200)} {int((YBOT-0.6)*200)} {int((XR+1.5)*200)} {int((YTOP+0.6)*200)}"',
         f'property FIXED_BBOX "{int(-5*200)} {int(YBOT*200)} {int((XR+1.5)*200)} {int(YTOP*200)}"',
         "select top cell", "drc catchup; drc check; drc catchup",
         'puts "DRC_COUNT: [drc listall count total]"',
         'foreach {w b} [drc listall why] { puts "WHY: $w  n=[llength $b] first=[lindex $b 0]" }',
         "save adc_core", "gds write adc_core.gds", "quit -noprompt"]
open('adc_core_draw.tcl', 'w').write('\n'.join(hdr + out + tail))
print(f"macro bbox x {-5} .. {XR+1.5:.1f}  y {YBOT} .. {YTOP:.1f}   array x 4..{ARR_X1:.1f}")
