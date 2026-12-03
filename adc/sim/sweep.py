import sys, os, json, numpy as np
import sar_cosim as S
tag=sys.argv[1] if len(sys.argv)>1 else 'sch'
if len(sys.argv)>2: S.CORE=os.path.abspath(sys.argv[2])
vs=list(np.round(np.linspace(0.03,4.97,25),4))
res=[]
for v in vs:
    c,_=S.convert(v); res.append((float(v),c)); print(v,c,flush=True)
json.dump(res,open(f'sweep_{tag}.json','w')); print('done')
