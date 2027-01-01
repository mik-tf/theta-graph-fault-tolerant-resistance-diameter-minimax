"""Draw the network, the integer cutoff and the verification data."""
from pathlib import Path
from shutil import copyfile
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np

root = Path(__file__).resolve().parents[1]
out = root/'figures'
out.mkdir(exist_ok=True)
plt.rcParams.update({'font.family':'DejaVu Serif', 'mathtext.fontset':'dejavuserif',
                     'font.size':11, 'axes.spines.top':False, 'axes.spines.right':False,
                     'pdf.fonttype':42, 'axes.titlepad':12, 'axes.titlesize':12})
ink, blue = '#192936', '#006d75'


def save(fig, i):
    for ext in ('png', 'pdf'):
        path = out/(['fig1','fig2','fig3'][i-1]+'.'+ext)
        fig.savefig(path, dpi=240, bbox_inches='tight', pad_inches=.09,
                    metadata={'CreationDate':None} if ext=='pdf' else {})
        if i == 1:
            (root/'intro/figures').mkdir(parents=True, exist_ok=True)
            copyfile(path, root/'intro/figures'/path.name)
    plt.close(fig)


fig, axes = plt.subplots(1, 3, figsize=(9, 2.35))
for ax, title, cut in zip(axes, ['Intact','Long edge lost','Short edge lost'], [-1,0,1]):
    for k, (n, h) in enumerate([(7,.41),(4,0),(4,-.41)]):
        x = np.linspace(0,1,n+1)
        y = h*np.sin(np.pi*x)
        for j in range(n):
            if k == cut and j == n//2:
                continue
            ax.plot(x[j:j+2],y[j:j+2],color=blue if k==cut else ink,lw=2)
        ax.scatter(x,y, s=24, color=ink,zorder=3)
        if k == cut:
            ax.scatter(x[n//2:n//2+2], y[n//2:n//2+2], s=44,
                       facecolor='white',edgecolor=blue,linewidth=1.8,zorder=4)
    ax.text(-.06,0,'$u_0$',ha='right',va='center')
    ax.text(1.06,0,'$u_1$',ha='left',va='center')
    ax.set(xlim=(-.22,1.22),ylim=(-.47,.47),title=title)
    ax.axis('off')
fig.subplots_adjust(wspace=.1)
save(fig,1)


def panels(a,b):
    fig,(u,v)=plt.subplots(1,2,figsize=(8.5,3.25))
    fig.subplots_adjust(wspace=.43,bottom=.28)
    for ax, title in [(u,a),(v,b)]:
        ax.set_title(title)
        ax.grid(axis='y',color='.88',lw=.7)
        ax.set_axisbelow(True)
    return fig,u,v


def legend(ax):
    ax.legend(loc='upper center',bbox_to_anchor=(.5,-.32),ncol=2,frameon=False,
              handlelength=1.4,columnspacing=1.3,fontsize=10)


fig,u,v=panels('Value at $m=5$','Integer regimes')
for x,style,col,name in [(np.arange(5,9),'s',ink,'Strict bound'),(np.arange(9,18),'o-',blue,'Optimum')]:
    u.plot(x,(np.sqrt(x*(x-1))+5)**2,style,color=col,ms=5,label=name)
u.set(xlabel='$L$',ylabel='Resistance',xticks=range(5,18,3))
for k in (0,1):
    x,y=zip(*[(m,l) for m in range(2,11) for l in range(m,21) if (l>=2*m-1)==k])
    v.scatter(x,y,marker=['s','o'][k],s=14,c=[ink,blue][k],label=['Strict bound','Attained'][k])
v.set(xlabel='$m$',ylabel='$L$',xticks=range(2,11,2),yticks=range(2,21,3))
legend(u)
legend(v)
save(fig,2)

fig,u,v=panels('Balanced design at $m=5$','Long deletions')
x=np.arange(9,21)
s=np.sqrt(x*(x-1))
u.plot(x,s/x/(s+5),'o-',color=blue,label='$x^*$')
u.plot(x,.5/(s+5),'s--',color=ink,label='$y^*$')
u.set(xlabel='$L$',ylabel='Conductance per edge',xticks=range(9,21,2))
legend(u)
data=np.loadtxt(root/'results/verify.txt',skiprows=1,max_rows=45)
for k in (0,1):
    rows=data[(data[:,1]>=2*data[:,0]-1)==k]
    v.scatter(rows[:,1], rows[:,2],s=21,marker=['s','o'][k],facecolors='none',
              edgecolors=[ink,blue][k],label=['Short regime','Long regime'][k])
v.set(xlabel='$L$',ylabel='Maximum absolute error',yscale='log',xticks=range(2,17,2))
legend(v)
save(fig,3)
