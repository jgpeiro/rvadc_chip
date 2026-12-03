"""Measure effective CDAC weights and top-plate sampling transfer from the transistor-level core,
then run the SAR algorithm on a dense input sweep to get the static transfer curve, DNL and INL."""
import subprocess, re, os, sys, json, numpy as np
HERE=os.path.dirname(os.path.abspath(__file__))
CORE=os.path.abspath(sys.argv[2]) if len(sys.argv)>2 else HERE+'/../xschem/lvs/adc_core.spice'
TAG=sys.argv[1] if len(sys.argv)>1 else 'sch'

def subckt_ports(path, name='adc_core'):
    txt=open(path).read().replace('\n+',' ')
    import re as _re
    m=_re.search(r'^\.subckt\s+'+name+r'\s+([^\n]*)',txt,_re.M|_re.I)
    return m.group(1).split()

PORTS_DEFAULT=['VIN','VREF','VCM','SAMP','COMP_CLK']+[f'CM{k}' for k in range(7)]+[f'PG{k}' for k in range(7)]+[f'NG{k}' for k in range(7)]+['COMP_P','COMP_N','VDD','VSS']
def sim(vin, events, tend, probes):
    """events: dict signal -> list of (t, level)"""
    init={'SAMP':1,'COMP_CLK':0,**{f'CM{k}':1 for k in range(7)},**{f'PG{k}':1 for k in range(7)},**{f'NG{k}':0 for k in range(7)}}
    PORTS=[p for p in subckt_ports(CORE)]
    nets={p:p.lower() for p in PORTS}; nets['VSS']='0'
    s=["* weights",f".include {HERE}/models.inc",f".include {CORE}","X1 "+' '.join(nets[p] for p in PORTS)+" adc_core",
       "VDD vdd 0 5","VREF vref 0 5","VCM vcm 0 2.5",f"VIN vin 0 {vin}","CP comp_p 0 20f","CN comp_n 0 20f"]
    for n,v0 in init.items():
        pts=[(0,v0*5)]; lv=v0
        for t,l in sorted(events.get(n,[])): pts+=[(t-1e-9,lv*5),(t,l*5)]; lv=l
        s.append(f"V{n} {n.lower()} 0 pwl("+' '.join(f'{a:.4e} {b}' for a,b in pts)+")")
    s+=[".control",f"tran 0.5n {tend:.4e} 0 0.5n"]+[f"meas tran p{i} find v(x1.x) at={t:.4e}" for i,t in enumerate(probes)]+[".endc",".end"]
    fn=f'{HERE}/w_{os.getpid()}.sp'; open(fn,'w').write('\n'.join(s))
    o=subprocess.run(['ngspice','-b',fn],capture_output=True,text=True).stdout
    return [float(re.search(rf'^p{i}\s*=\s*([-\d.e+]+)',o,re.M).group(1)) for i in range(len(probes))]
# 1) sampling transfer: X after the top switch opens
vh=[0.2,1.0,2.5,4.0,4.8]; xh=[sim(v,{'SAMP':[(100e-9,0)]},300e-9,[290e-9])[0] for v in vh]
gfit=np.polyfit(vh,xh,1)
# 2) capacitor weights: move cap k VCM->VREF->GND->VCM with VIN=VCM
ev={'SAMP':[(100e-9,0)]}; probes=[]; T0=200e-9; P=500e-9
for k in range(7):
    t=T0+k*P
    ev.setdefault(f'CM{k}',[]).extend([(t,0),(t+370e-9,1)])
    ev.setdefault(f'PG{k}',[]).extend([(t+50e-9,0),(t+160e-9,1)])
    ev.setdefault(f'NG{k}',[]).extend([(t+210e-9,1),(t+320e-9,0)])
    probes+=[t-5e-9,t+150e-9,t+310e-9]
x=sim(2.5,ev,T0+7*P,probes)
w=[(x[3*k+1]-x[3*k+2])/5.0 for k in range(7)]
ideal=[2**k/128 for k in range(7)]
# 3) SAR on the linear model
def sar(vin):
    xh=np.polyval(gfit,vin); vb=np.full(7,2.5); code=0
    for j in range(7,-1,-1):
        X=xh+sum(w[k]*(vb[k]-2.5) for k in range(7))
        bit=X>2.5; code|=int(bit)<<j
        if j>0: vb[j-1]=0.0 if bit else 5.0
    return code
vs=np.linspace(0,5,200001); codes=np.array([sar(v) for v in vs])
tr=[vs[np.argmax(codes>=c)] for c in range(1,256)]   # transition levels
tr=np.array(tr); lsb=(tr[-1]-tr[0])/254
dnl=np.diff(tr)/lsb-1; inl=(tr-(tr[0]+lsb*np.arange(255)))/lsb
res=dict(vh=vh,xh=xh,gain=gfit[0],offset=gfit[1],w=w,w_ideal=ideal,
         offset_lsb=float((tr[0]-5/256)/(5/256)), gain_err_pct=float((lsb/(5/256)-1)*100),
         dnl_max=float(np.max(np.abs(dnl))),inl_max=float(np.max(np.abs(inl))),
         missing=int(np.sum(np.diff(np.unique(codes))>1)),codes_seen=int(len(np.unique(codes))))
json.dump(res,open(f'{HERE}/weights_{TAG}.json','w'),indent=1)
np.savez(f'{HERE}/linearity_{TAG}.npz',tr=tr,dnl=dnl,inl=inl,vs=vs[::50],codes=codes[::50])
print(json.dumps({k:(round(v,5) if isinstance(v,float) else v) for k,v in res.items() if k not in('vh','xh')},indent=0))
print('weights rel. error %:',[round((a/b-1)*100,3) for a,b in zip(w,ideal)])
