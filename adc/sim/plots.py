import sys, json, numpy as np; sys.path.insert(0,'/home/claude/ic'); from plotstyle import *
S='/home/claude/soc/shots/'
# comparator
fig,ax=plt.subplots(2,1,figsize=(8,4.6),sharex=True)
for a,tag,ttl in ((ax[0],'p','ΔV = +1 mV (INP > INN)'),(ax[1],'n','ΔV = −1 mV (INP < INN)')):
    d=np.loadtxt(f'cmp_{tag}.txt'); t=d[:,0]*1e9
    a.plot(t,d[:,1],color='#999999',lw=1.2,label='CLK'); a.plot(t,d[:,7],color=C[0],lw=1.4,ls='--',label='outp (latch)'); a.plot(t,d[:,9],color=C[1],lw=1.4,ls='--',label='outn (latch)')
    a.plot(t,d[:,3],color=C[2],label='COMP_P'); a.plot(t,d[:,5],color=C[6],label='COMP_N')
    a.set_title(ttl,fontsize=10); a.set_ylabel('V'); a.set_ylim(-0.3,5.5)
ax[1].legend(fontsize=7,ncol=5,loc='upper center',bbox_to_anchor=(0.5,-0.35)); ax[1].set_xlabel('time (ns)')
fig.suptitle('StrongARM comparator: 1 mV input, decision in ≈0.9 ns',x=0.01,ha='left',fontsize=12,fontweight='bold'); fig.tight_layout(); fig.savefig(S+'02d_comparator_sim.png')
# one conversion
w=np.loadtxt('conv_wave.txt'); t=w[:,0]*1e6; x=w[:,1]
fig,ax=plt.subplots(2,1,figsize=(9,5.4),sharex=True,gridspec_kw=dict(height_ratios=[3,1.2]))
ax[0].plot(t,x,color=C[0],label='top plate X'); ax[0].axhline(2.5,color='#999',lw=1,ls='--'); ax[0].text(t[0]+0.02,2.56,'VCM = 2.5 V',fontsize=8,color=TXT2)
ax[0].plot(t,w[:,9],color=C[1],lw=1.2,label='bottom plate C6'); ax[0].plot(t,w[:,11],color=C[3],lw=1.2,label='bottom plate C5')
ax[0].set_ylabel('V'); ax[0].legend(fontsize=8,loc='lower right'); ax[0].set_title('Post-layout SAR conversion, VIN = 3.21 V (code 169)')
ax[1].plot(t,w[:,3],color='#888',lw=1,label='COMP_CLK'); ax[1].plot(t,w[:,5],color=C[2],lw=1.4,label='COMP_P'); ax[1].plot(t,w[:,7],color=C[6],lw=1.2,label='SAMP')
ax[1].legend(fontsize=7,ncol=3,loc='upper right'); ax[1].set_xlabel('time (µs)'); ax[1].set_ylabel('V')
fig.tight_layout(); fig.savefig(S+'02e_conversion_waveform.png')
# transfer errors
fig,a=plt.subplots(figsize=(8,3.8))
for tag,col,lab in (('sch',C[0],'schematic'),('pex',C[6],'post-layout (extracted)')):
    r=json.load(open(f'sweep_{tag}.json')); v=np.array([p[0] for p in r]); c=np.array([p[1] for p in r]); ideal=np.minimum(255,np.floor(v/5*256))
    a.plot(v,c-ideal,'o-',color=col,ms=6,mec='white',mew=1.5,lw=1.5,label=lab)
a.axhline(0,color='#999',lw=1); a.set_xlabel('VIN (V)'); a.set_ylabel('code − ideal (LSB)'); a.legend(fontsize=8)
a.set_title('Full transistor-level conversions (25 inputs, VREF = 5 V)'); fig.savefig(S+'02f_conversion_error.png')
# DNL / INL
fig,ax=plt.subplots(2,1,figsize=(8,4.8),sharex=True)
for tag,col,lab in (('sch',C[0],'schematic'),('pex',C[6],'post-layout')):
    z=np.load(f'linearity_{tag}.npz'); k=np.arange(1,255)
    ax[0].plot(k,z['dnl'],color=col,lw=1.2,label=lab); ax[1].plot(np.arange(1,256),z['inl'],color=col,lw=1.2,label=lab)
ax[0].set_ylabel('DNL (LSB)'); ax[1].set_ylabel('INL (LSB)'); ax[1].set_xlabel('code'); ax[0].legend(fontsize=8,loc='lower left')
ax[0].set_title('Static linearity from extracted CDAC weights')
for a in ax: a.set_ylim(-0.3,0.3)
fig.tight_layout(); fig.savefig(S+'02g_dnl_inl.png')
print(json.load(open('weights_pex.json'))['dnl_max'], json.load(open('weights_pex.json'))['inl_max'])
