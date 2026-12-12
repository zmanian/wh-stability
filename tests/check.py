"""Check the full numerical inventory, residuals, and consistency across solvers."""
import csv,sys
from pathlib import Path
from shoot import rho,log
if not __debug__:
    raise RuntimeError("Assertions required")
reference=Path(__file__).resolve().parents[1]/'data/matched.csv'
def read(path):
    with open(path) as handle:
        rows=list(csv.reader(handle))[1:]
    values={(r[0],float(r[1])):list(map(float,r[2:])) for r in rows}
    mus=(.003,.001,.0003,.0001)
    assert len(rows)==len(values)==8
    for mu in mus:
        a,b=(values[m,mu] for m in ('Radau','DOP853'))
        assert 0<=a[0]<1e-8 and 0<=b[0]<1e-8
        assert all(abs(u-v)<1e-8 for u,v in zip(a[1:],b[1:]))
    return values
saved=read(reference)
if len(sys.argv)>1:
    fresh=read(sys.argv[1])
    for key in saved:
        assert all(abs(u-v)<1e-7 for u,v in zip(saved[key],fresh[key]))
assert abs(log((rho+2)/(rho-1))-3/rho)<1e-11
print("Two methods agree for all four rates. Conditional limits:",8/9,2/3,3/rho,rho*log(1+2/rho)-2)
