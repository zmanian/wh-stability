"""Illustration only. Solve a crest-to-crest shooting problem by two ODE methods."""
from math import exp,log
import numpy as np
import scipy
from scipy.integrate import solve_ivp
from scipy.optimize import root,brentq
import csv,sys

rho=brentq(lambda r:log((r+2)/(r-1))-3/r,1.01,3)
def evaluate(mu,method,tol):
    lam=rho*(1+mu)
    k=mu*lam
    def dynamics(t,state):
        u,p,y=state
        return p,k-mu*p-y,exp(u)-y
    def zero(t,state):return state[1]
    def shoot(z,details=False):
        u,y=z
        assert y>k
        state=(u,0,y)
        times=[]
        for way in (1,-1):
            zero.terminal=True
            zero.direction=way
            sol=solve_ivp(dynamics,(0,6/mu),state,rtol=tol,atol=tol*0.01,
                          method=method,events=zero)
            assert sol.status==1 and sol.t[-1]>1
            state=sol.y[:,-1];times.append(sol.t[-1])
            if way==1:minimum=mu*(state[0]-log(k))
        residual=state[[0,2]]-z
        if details:return (max(abs(residual)),exp(u),y,mu*sum(times),minimum)
        return residual
    res=root(shoot,[log(8/9),2/3],tol=1e-9)
    values=shoot(res.x,True)
    assert values[0]<1e-7 and np.isfinite(values).all()
    return values
if __name__=='__main__':
    writer=csv.writer(sys.stdout)
    writer.writerow(['method','mu','closure','peak_x','peak_y','scaled_period','scaled_log_X_min'])
    for method,tol in [('DOP853',2e-11),('Radau',2e-10)]:
        for mu in [.003,.001,.0003,.0001]:
            writer.writerow([method,mu,*evaluate(mu,method,tol)])
            sys.stdout.flush()
