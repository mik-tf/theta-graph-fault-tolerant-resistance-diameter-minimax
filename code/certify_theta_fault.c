// All resistances multiplied by sqrt(L(L-1))/(sqrt(L(L-1))+m).
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
typedef int64_t I;
typedef struct { I a,b; } Q;
static I d;
static Q add(Q x,Q y){return (Q){x.a+y.a,x.b+y.b};}
static Q scale(Q x,I n){return (Q){x.a*n,x.b*n};}
static Q sub(Q x,Q y){return add(x,scale(y,-1));}
static Q mul(Q x,Q y){return (Q){x.a*y.a+d*x.b*y.b,x.a*y.b+x.b*y.a};}
static int signq(Q x){
    if(x.a<0)return -signq(scale(x,-1));
    if(x.b>=0)return x.a||x.b;
    I delta=x.a*x.a-d*x.b*x.b;
    return (delta>0)-(delta<0);
}
static Q larger(Q x,Q y){return signq(sub(x,y))>0?x:y;}
static Q arc(Q r,Q c){return mul(r,sub(c,r));}
// Return the diameter times the cycle length. For each cycle distance
// the first endpoint may be a pole (so scanning from both poles suffices
// for tip pairs). Scan cycle-only pairs independently.
static Q diameter(int n,Q e,int p,Q a,int q,Q b,int f,int mutant){
    Q v[91], A=scale(a,p), c=add(A,scale(b,q));
    for(int i=0;i<p;i++)v[i]=scale(a,i);
    for(int i=0;i<q;i++)v[p+i]=add(A,scale(b,i));
    Q left=mul(c,scale(e,f)),right=mul(c,scale(e,n-1-f));
    Q best=add(add(left,right),arc(A,c));
    if(mutant==1)best=add(best,mul(c,e));
    for(int i=0;i<p+q;i++){
        best=larger(best,add(left,arc(v[i],c)));
        Q r=sub(v[i],A);
        if(i<p)r=scale(r,-1);
        best=larger(best,add(right,arc(r,c)));
        for(int j=0;j<i;j++)best=larger(best,arc(sub(v[i],v[j]),c));
    }
    return best;
}
static int test(int L,int m,int mutant){
    d=L*(L-1);
    Q x={L,0},y={0,2},goal={d,m};
    if(mutant==2)goal.b++;
    if(mutant==3)y.b++;
    int ok=L>=2*m-1+(mutant==4);
    int a=3*L-4,b=6*m-8;
    if((L*a*a>=(L-1)*b*b)!=ok)return 0;
    Q cycle=scale(y,2*m);
    for(int f=0;f<L;f++)
        if(signq(sub(diameter(L,x,m,y,m,y,f,mutant),mul(goal,cycle))))return 0;
    cycle=add(scale(x,L),scale(y,m));
    for(int f=0;f<m;f++){
        int z=signq(sub(diameter(m,y,L,x,m,y,f,0),mul(goal,cycle)));
        if(ok?z>=0:z<=0)return 0;
    }
    return 1;
}
int main(void){
    int count=0,cuts=0,shorts=0;
    for(int m=2;m<=20;m++)for(int L=m;L<=45;L++){
        if(!test(L,m,0))return EXIT_FAILURE;
        if(L>=2*m-1)count++;else shorts++;
        cuts+=L+2*m;
    }
    printf("PASS m=2..20 L=m..45 long=%d short=%d boundary=19 deletions=%d (short twins by symmetry)\n",count,shorts,cuts);
    for(int k=1;k<=4;k++)if(test(5,3,k))return EXIT_FAILURE;
    puts("PASS 4/4 rejected: extra stub, wrong target, short resistance, shifted cutoff");
    return 0;
}
