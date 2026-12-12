"""Check algebra independently of the shooting code. No proof of compactness."""
import sympy as sp
if not __debug__:
    raise RuntimeError("Assertions required")

def zero(value):
    assert sp.cancel(value) == 0, value

b,c,X,Y,Z=sp.symbols("b c X Y Z",positive=True)
mu,lam=b/c,1/c
k=mu*lam
def fast(f):
    return (X*(1-Y)*f.diff(X)+b*(Z-Y)*f.diff(Y)+c*(X-Z)*f.diff(Z))/c
x,p,y=k*X,lam*(1-Y),k*Z
zero(fast(x)-p*x)
zero(fast(p)-k+mu*p+y)
zero(fast(y)-x+y)
zero(fast(fast(p))+(1+mu)*fast(p)+mu*p+x-k)

# The three moment identities follow by averaging these total derivatives.
m,l,x,p,w=sp.symbols('m l x p w')
def deriv(f):
    return p*x*f.diff(x)+w*f.diff(p)+(m*l-(1+m)*w-m*p-x)*f.diff(w)
zero(deriv(p*w+(1+m)*p**2/2+x)-(w**2-m*p**2+m*l*p))
zero(deriv(w**2/2+m*p**2/2+(x-m*l)*p)-x*p**2+(1+m)*w**2)
zero(deriv(p**2*w+(1+m)*p**3/3)-(2*p*w**2-m*p**3-x*p**2+m*l*p**2))

# Exact pulse and matching equation.
z,R=sp.symbols("z R",positive=True)
x,p,y=6*z/(1+z)**3,-2+3/(1+z),3*z/(1+z)**2
for f,g in [(x,p*x),(p,-y),(y,x-y)]:
    zero(z*f.diff(z)-g)
zero(p.subs(z,sp.Rational(1,2)))
zero(sp.diff(sp.log((R+2)/(R-1))-3/R,R)-3*(R-2)/(R**2*(R+2)*(R-1)))

# Sign-adjusted adjoint and the cubic endpoint bound.
A,B,V,g,g1,g2,t=sp.symbols("A B V g g1 g2 t")
s=b+c
a=s*s+b*c
def adj(f):
    return c*X*V*f.diff(A)+(A+b*B)*f.diff(B)+(b*B+c*V)*f.diff(V)
zero(adj(adj(adj(V)))-s*adj(adj(V))+b*c*adj(V)-b*c*X*V)
zero((s+t)*(s+t-b)*(s+t-c)-(s*b*c+a*t+2*s*t**2+t**3))
H=2*s-3*g1/(2*g)
L=a+(g2-2*s*g1-a)/g
zero(g*(b*c*(s-X)-b**3+H*b**2-L*b)-(a*b-b*c*g*X-b*g2+(2*s*b-3*b**2/2)*g1))
print("Exact algebra passed")
