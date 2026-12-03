"""Transistor-level SAR conversion driven by the real SAR RTL timing.
For each bit k the analog core is simulated from t=0 with the decisions found so far
(Icarus Verilog produces the exact control waveforms), and the comparator output at the
end of the k-th evaluation window gives the next decision."""
import subprocess, re, sys, os, numpy as np
HERE=os.path.dirname(os.path.abspath(__file__))
CORE=os.environ.get('CORE',HERE+'/../xschem/lvs/adc_core.spice'); SUBCKT=os.environ.get('SUBCKT','adc_core')

def subckt_ports(path, name='adc_core'):
    txt=open(path).read().replace('\n+',' ')
    import re as _re
    m=_re.search(r'^\.subckt\s+'+name+r'\s+([^\n]*)',txt,_re.M|_re.I)
    return m.group(1).split()

PORTS_DEFAULT=['VIN','VREF','VCM','SAMP','COMP_CLK']+[f'CM{k}' for k in range(7)]+[f'PG{k}' for k in range(7)]+[f'NG{k}' for k in range(7)]+['COMP_P','COMP_N','VDD','VSS']
TR=1e-9
def stimulus(dec):
    bits=''.join('1' if d else '0' for d in dec).ljust(8,'0')
    sf=f'stim_{os.getpid()}.txt'
    subprocess.run(['vvp',HERE+'/stim',f'+dec={bits}',f'+out={sf}'],cwd=HERE,capture_output=True)
    rows=[l.split() for l in open(HERE+'/'+sf)]
    t=[float(r[0])*1e-12 for r in rows]          # $time in ps (timescale 1ns/1ps)
    sig={'SAMP':[int(r[1]) for r in rows],'COMP_CLK':[int(r[5]) for r in rows]}
    for name,col in (('CM',2),('PG',3),('NG',4)):
        for k in range(7): sig[f'{name}{k}']=[int(r[col][6-k]) for r in rows]
    return t,sig
def pwl(t,v):
    pts=[(0,v[0]*5)]
    for j in range(1,len(v)):
        if v[j]!=v[j-1]: pts+=[(t[j]-TR,v[j-1]*5),(t[j],v[j]*5)]
    return 'pwl('+' '.join(f'{a:.5e} {b}' for a,b in pts)+')'
def run(vin,dec,k,save=None,vref=5.0,vcm=2.5,extra='',corner='typical'):
    t,sig=stimulus(dec)
    falls=[t[j] for j in range(1,len(t)) if sig['COMP_CLK'][j-1]==1 and sig['COMP_CLK'][j]==0]
    tend=falls[k]-TR
    PORTS=[p for p in subckt_ports(CORE)]
    nets={p:p.lower() for p in PORTS}; nets['VSS']='0'
    s=["* sar cosim",f".include {HERE}/models.inc" if corner=='typical' else f".include {HERE}/models_{corner}.inc",f".include {CORE}",
       "X1 "+' '.join(nets[p] for p in PORTS)+f" {SUBCKT}",
       "VDD vdd 0 5",f"VREF vref 0 {vref}",f"VCM vcm 0 {vcm}",f"VIN vin 0 {vin}","CP comp_p 0 20f","CN comp_n 0 20f",extra]
    for n,v in sig.items(): s.append(f"V{n} {n.lower()} 0 {pwl(t,v)}")
    s+=[".control",f"tran 0.5n {tend:.5e} 0 0.5n",f"meas tran cp find v(comp_p) at={tend-2e-9:.5e}"]
    if save: s.append(f"wrdata {save} v(x1.x) v(comp_clk) v(comp_p) v(samp) v(x1.bp6) v(x1.bp5) v(x1.bp0)")
    s+=[".endc",".end"]
    fn=f'{HERE}/cos_{os.getpid()}.sp'; open(fn,'w').write('\n'.join(s))
    o=subprocess.run(['ngspice','-b',fn],capture_output=True,text=True,cwd=HERE).stdout
    m=re.search(r'^cp\s*=\s*([-\d.e+]+)',o,re.M)
    if not m: print(o[-2000:]); raise SystemExit
    return float(m.group(1))>2.5
def convert(vin,save=None,**kw):
    dec=[]
    for k in range(8): dec.append(run(vin,dec,k,save=save if k==7 else None,**kw))
    return sum(int(d)<<(7-i) for i,d in enumerate(dec)),dec
if __name__=='__main__':
    import time
    for v in map(float,sys.argv[1:] or ['1.234']):
        t0=time.time(); c,d=convert(v,save=HERE+'/conv_wave.txt')
        print(f'vin={v:.4f} code={c} ideal={min(255,int(v/5*256))} ({time.time()-t0:.1f}s)')
