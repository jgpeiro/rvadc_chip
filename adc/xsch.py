"""Tiny helper to write Xschem schematics where every device pin gets a net label."""
import re, os
PDKX=os.environ.get('PDKPATH','/opt/conda/envs/eda/share/pdk/gf180mcuC')+'/libs.tech/xschem/'
SYSX='/opt/conda/envs/eda/share/xschem/xschem_library/'
def pins_of(sym):
    for base in (PDKX, SYSX, os.getcwd()+'/'):
        p=base+sym
        if os.path.exists(p): break
    pins={}
    for line in open(p):
        m=re.match(r'B 5 (\S+) (\S+) (\S+) (\S+) \{name=(\S+)',line)
        if m:
            x1,y1,x2,y2=map(float,m.groups()[:4]); pins[m.group(5)]=((x1+x2)/2,(y1+y2)/2)
    return pins
class Sch:
    def __init__(s): s.t=['v {xschem version=3.4.5 file_version=1.2}','G {}','K {}','V {}','S {}','E {}']; s.k=0
    def lab(s,x,y,net,side):
        s.k+=1
        rot,flip={'L':(0,0),'R':(0,1),'T':(1,0),'B':(3,0)}[side]
        dx,dy={'L':(-30,0),'R':(30,0),'T':(0,-30),'B':(0,30)}[side]
        s.t.append(f'N {x} {y} {x+dx} {y+dy} {{lab={net}}}')
        s.t.append(f'C {{devices/lab_pin.sym}} {x+dx} {y+dy} {rot} {flip} {{name=l{s.k} sig_type=std_logic lab={net}}}')
    def dev(s,sym,x,y,attrs,nets):
        s.t.append(f'C {{{sym}}} {x} {y} 0 0 {{{attrs}}}')
        for pn,(px,py) in pins_of(sym).items():
            if pn not in nets: continue
            ax,ay=x+px,y+py
            side='L' if px<-5 else 'R' if px>5 else ('T' if py<0 else 'B')
            s.lab(ax,ay,nets[pn],side)
    def mos(s,name,x,y,model,W,L,d,g,src,b,m=1):
        a=(f"name={name}\nL={L}u\nW={W}u\nnf=1\nmult={m}\nm={m}\nad=\"'int((nf+1)/2) * W/nf * 0.18u'\"\npd=\"'2*int((nf+1)/2) * (W/nf + 0.18u)'\"\n"
           f"as=\"'int((nf+2)/2) * W/nf * 0.18u'\"\nps=\"'2*int((nf+2)/2) * (W/nf + 0.18u)'\"\nnrd=\"'0.18u / W'\" nrs=\"'0.18u / W'\"\nsa=0 sb=0 sd=0\nmodel={model}\nspiceprefix=X")
        s.dev(f'symbols/{model}.sym',x,y,a,dict(D=d,G=g,S=src,B=b))
    def mim(s,name,x,y,W,L,top,bot,m=1):
        a=f"name={name}\nW={W}e-6\nL={L}e-6\nmodel=cap_mim_2f0_m4m5_noshield\nspiceprefix=X\nm={m}"
        pins=list(pins_of('symbols/cap_mim_2f0fF.sym'))
        s.dev('symbols/cap_mim_2f0fF.sym',x,y,a,{pins[0]:top,pins[1]:bot})
    def pin(s,kind,x,y,net):
        s.k+=1; s.t.append(f'C {{devices/{kind}.sym}} {x} {y} 0 {1 if kind=="iopin" else 0} {{name=p{s.k} lab={net}}}')
    def text(s,txt,x,y,sz=0.4): s.t.append(f'T {{{txt}}} {x} {y} 0 0 {sz} {sz} {{}}')
    def code(s,name,x,y,val,tcl=False):
        f='format="tcleval( @value )"\n' if tcl else ''
        s.t.append(f'C {{devices/code_shown.sym}} {x} {y} 0 0 {{name={name} only_toplevel=true\n{f}value="{val}"}}')
    def save(s,fn): open(fn,'w').write('\n'.join(s.t)+'\n')
def box_sym(fn,left,right,top=(),bottom=(),w=140,title=''):
    n=max(len(left),len(right)); h=max(n*20+20,80)
    t=['v {xschem version=3.4.5 file_version=1.2}','G {}','K {type=subcircuit','format="@name @pinlist @symname"','template="name=x1"','}','V {}','S {}','E {}']
    x0,x1,y0,y1=-w/2,w/2,-h/2,h/2
    t+= [f'L 4 {x0} {y0} {x1} {y0} {{}}',f'L 4 {x1} {y0} {x1} {y1} {{}}',f'L 4 {x1} {y1} {x0} {y1} {{}}',f'L 4 {x0} {y1} {x0} {y0} {{}}']
    for i,p in enumerate(left):
        y=y0+20+i*20; t+=[f'B 5 {x0-22.5} {y-2.5} {x0-17.5} {y+2.5} {{name={p} dir=inout}}',f'L 4 {x0-20} {y} {x0} {y} {{}}',f'T {{{p}}} {x0+4} {y-6} 0 0 0.13 0.13 {{}}']
    for i,p in enumerate(right):
        y=y0+20+i*20; t+=[f'B 5 {x1+17.5} {y-2.5} {x1+22.5} {y+2.5} {{name={p} dir=inout}}',f'L 4 {x1} {y} {x1+20} {y} {{}}',f'T {{{p}}} {x1-4} {y-6} 0 1 0.13 0.13 {{}}']
    for i,p in enumerate(top):
        x=x0+30+i*40; t+=[f'B 5 {x-2.5} {y0-22.5} {x+2.5} {y0-17.5} {{name={p} dir=inout}}',f'L 4 {x} {y0-20} {x} {y0} {{}}',f'T {{{p}}} {x+3} {y0+4} 0 0 0.12 0.12 {{}}']
    for i,p in enumerate(bottom):
        x=x0+30+i*40; t+=[f'B 5 {x-2.5} {y1+17.5} {x+2.5} {y1+22.5} {{name={p} dir=inout}}',f'L 4 {x} {y1} {x} {y1+20} {{}}',f'T {{{p}}} {x+3} {y1-16} 0 0 0.12 0.12 {{}}']
    t+=[f'T {{{title}}} {x0+5} {y0+h/2-10} 0 0 0.2 0.2 {{}}', f'T {{@name}} {x1-40} {y0-18} 0 0 0.15 0.15 {{}}']
    open(fn,'w').write('\n'.join(t)+'\n')
