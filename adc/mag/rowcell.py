"""Row-template analog cell generator for Magic (GF180MCU 5 V devices).

Template (y, um):  bottom metal3 tracks (y<-0.6) | VSS rail 0..1 | NMOS row (diff from 2.0)
                   | channel (gate pads) | PMOS row (diff from 10.5) | VDD rail 15.5..16.5 | top tracks
Routing rules: NMOS terminals drop to *bottom* tracks, PMOS terminals rise to *top* tracks on Metal2 stubs;
nets present on both sides are joined by a Metal2 riser in a reserved lane. Sources on VSS/VDD go
straight to the rails in Metal1. Gate pads sit beside each device (poly bar extended sideways) so no
gate stub shares an x position with a diffusion stub. Cells built on this template abut seamlessly
(rails, well, global tracks)."""
YN, YP = 2.0, 10.5          # NMOS / PMOS diffusion bottom
VSS_R, VDD_R = (0.0, 1.0), (15.5, 16.5)
TRK = 1.2                   # track pitch
def ybot(i): return -1.4 - TRK * i     # bottom track centre
def ytop(i): return 17.9 + TRK * i     # top track centre
R = 1.0                     # S/D region width

class Cell:
    def __init__(s, name, width, bottom_tracks, top_tracks, global_nets=('VCM', 'VREF')):
        s.name, s.W = name, width
        s.bt = {n: i for i, n in enumerate(bottom_tracks)}   # net -> bottom track index
        s.tt = {n: i for i, n in enumerate(top_tracks)}
        s.glob = global_nets
        s.out = []; s.stubs = []; s.xs = {}   # xs: (side,net) -> list of x where stubs land on the track
        s.ports = []; s.exits = []
    def P(s, l, x1, y1, x2, y2): s.out.append(f"p {l} {min(x1,x2):.3f} {min(y1,y2):.3f} {max(x1,x2):.3f} {max(y1,y2):.3f}")
    def via(s, kind, x, y, lo, hi, c=0.5, pad=0.8):
        s.P(lo, x-pad/2, y-pad/2, x+pad/2, y+pad/2); s.P(hi, x-pad/2, y-pad/2, x+pad/2, y+pad/2)
        s.P(kind, x-c/2, y-c/2, x+c/2, y+c/2)
    # --------------------------------------------------------------- devices
    def mos(s, typ, x0, Wf, L, nf, S, D, G, padx=None):
        """typ 'n' or 'p'. Returns x of the gate pad."""
        y0 = YN if typ == 'n' else YP
        W = (nf+1)*R + nf*L
        diff, dc = ('mvndiff', 'mvndc') if typ == 'n' else ('mvpdiff', 'mvpdc')
        s.P(diff, x0, y0, x0+W, y0+Wf)
        cs = [x0+i*(R+L)+R/2 for i in range(nf+1)]
        gx = [x0+R+j*(R+L) for j in range(nf)]
        for g in gx: s.P('poly', g, y0-0.4 if typ == 'n' else y0-0.5, g+L, y0+Wf+0.5 if typ == 'n' else y0+Wf+0.4)
        # gate bar: NMOS above diffusion, PMOS below diffusion; extended right to the pad
        if padx is None: padx = x0 + W + 1.05
        if typ == 'n': b0, b1 = y0+Wf+0.5, y0+Wf+1.3
        else:          b0, b1 = y0-1.3, y0-0.5
        s.P('poly', gx[0], b0, padx+0.4, b1)
        s.P('pc', padx-0.3, b0+0.1, padx+0.3, b1-0.1); s.P('metal1', padx-0.4, b0, padx+0.4, b1)
        s.term(typ, G, padx, (b0+b1)/2)
        for i, c in enumerate(cs):
            s.P(dc, c-0.25, y0+0.25, c+0.25, y0+Wf-0.25)
            net = S if i % 2 == 0 else D
            if typ == 'n' and net == 'VSS':  s.P('metal1', c-0.35, VSS_R[0], c+0.35, y0+Wf-0.15)
            elif typ == 'p' and net == 'VDD': s.P('metal1', c-0.35, y0+0.15, c+0.35, VDD_R[1])
            else:
                s.P('metal1', c-0.35, y0+0.15, c+0.35, y0+Wf-0.15)
                s.term(typ, net, c, y0+Wf/2)
        return padx
    def term(s, typ, net, x, y):
        """Metal2 stub from a metal1 access point to the net's track on the device's side."""
        side = 'b' if typ == 'n' else 't'
        ty = ybot(s.bt[net]) if side == 'b' else ytop(s.tt[net])
        s.via('via1', x, y, 'metal1', 'metal2')
        s.P('metal2', x-0.4, y, x+0.4, ty)
        s.via('via2', x, ty, 'metal2', 'metal3')
        s.xs.setdefault((side, net), []).append(x)
    def riser(s, net, x):
        yb, yt = ybot(s.bt[net]), ytop(s.tt[net])
        s.P('metal2', x-0.4, yb, x+0.4, yt)
        s.via('via2', x, yb, 'metal2', 'metal3'); s.via('via2', x, yt, 'metal2', 'metal3')
        s.xs.setdefault(('b', net), []).append(x); s.xs.setdefault(('t', net), []).append(x)
    def exit(s, net, x, side='b'):
        """Metal2 pin stub from the net's track to the cell edge (bottom or top)."""
        if side == 'b':
            y = ybot(s.bt[net]); ye = ybot(len(s.bt)) - 0.2
        else:
            y = ytop(s.tt[net]); ye = ytop(len(s.tt)) + 0.2
        s.P('metal2', x-0.4, y, x+0.4, ye); s.via('via2', x, y, 'metal2', 'metal3')
        s.xs.setdefault((side, net), []).append(x)
        s.exits.append((net, x, ye, side))
    # --------------------------------------------------------------- finish
    def build(s):
        W = s.W
        # rails, taps, well
        s.P('metal1', 0, VSS_R[0], W, VSS_R[1]); s.P('mvpsd', 0, 0.15, W, 0.85); s.P('mvpsc', 0.5, 0.3, W-0.5, 0.7)
        s.P('metal1', 0, VDD_R[0], W, VDD_R[1]); s.P('mvnsd', 0, 15.65, W, 16.35); s.P('mvnsc', 0.5, 15.8, W-0.5, 16.2)
        s.P('nwell', 0, 9.0, W, 17.2)
        # tracks
        for (side, net), xs in s.xs.items():
            y = ybot(s.bt[net]) if side == 'b' else ytop(s.tt[net])
            x1, x2 = (0, W) if net in s.glob else (min(xs)-0.4, max(xs)+0.4)
            s.P('metal3', x1, y-0.4, x2, y+0.4)
        for net in s.glob:      # global tracks always run full width even if unused in this cell
            if net in s.bt: s.P('metal3', 0, ybot(s.bt[net])-0.4, W, ybot(s.bt[net])+0.4)
            if net in s.tt: s.P('metal3', 0, ytop(s.tt[net])-0.4, W, ytop(s.tt[net])+0.4)
        yb = ybot(len(s.bt)) - 0.2; yt = ytop(len(s.tt)) + 0.2
        hdr = ["proc p {layer x1 y1 x2 y2} { box values ${x1}um ${y1}um ${x2}um ${y2}um; paint $layer }",
               "proc lbl {name layer x1 y1 x2 y2 idx cls use} {", "  box values ${x1}um ${y1}um ${x2}um ${y2}um",
               "  label $name FreeSans 0.3um 0 0 0 c $layer", "  port make $idx; port class $cls; port use $use }",
               f"load {s.name} -force", "snap internal"]
        lab = []; idx = 1
        seen = set()
        for net, x, ye, side in s.exits:
            if net in seen: continue
            seen.add(net)
            y1, y2 = (ye, ye+0.8) if side == 'b' else (ye-0.8, ye)
            lab.append(f"lbl {net} metal2 {x-0.4:.3f} {y1:.3f} {x+0.4:.3f} {y2:.3f} {idx} inout signal"); idx += 1
        for net in s.glob:
            if ('b', net) not in s.xs and ('t', net) not in s.xs: continue   # pass-through only: no port
            if net in s.bt: y = ybot(s.bt[net]); lab.append(f"lbl {net} metal3 0 {y-0.4:.3f} 0.8 {y+0.4:.3f} {idx} inout signal"); idx += 1
            if net in s.tt and net not in s.bt: y = ytop(s.tt[net]); lab.append(f"lbl {net} metal3 0 {y-0.4:.3f} 0.8 {y+0.4:.3f} {idx} inout signal"); idx += 1
        lab.append(f"lbl VDD metal1 0 {VDD_R[0]} 0.8 {VDD_R[1]} {idx} inout power"); idx += 1
        lab.append(f"lbl VSS metal1 0 {VSS_R[0]} 0.8 {VSS_R[1]} {idx} inout ground"); idx += 1
        tail = [f'property MASKHINTS_DUALGATE "0 {int((yb-0.6)*200)} {int(W*200)} {int((yt+0.6)*200)}"',
                f'property FIXED_BBOX "0 {int(yb*200)} {int(W*200)} {int(yt*200)}"',
                "select top cell", "drc catchup; drc check; drc catchup",
                'puts "DRC_COUNT: [drc listall count total]"',
                'foreach {w b} [drc listall why] { puts "WHY: $w  n=[llength $b] first=[lindex $b 0]" }',
                f"save {s.name}", "quit -noprompt"]
        return '\n'.join(hdr + s.out + lab + tail)
