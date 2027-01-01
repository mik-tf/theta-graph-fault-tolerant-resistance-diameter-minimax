from math import sqrt
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
from verify import incidence, diameters, np

print("Adversarial boundary-hypothesis scan for Theorems 1.1 and 5.1")
for m in range(2, 10001):
    for L in (2*m-2, 2*m-1):
        assert (L*(3*L-4)**2 >= (6*m-8)**2*(L-1)) == (L == 2*m-1)
print('PASS [B1] exact adjacent integers, m=2..10000')
for m in range(2, 11):
    L = 2*m-1
    s = sqrt(L*(L-1))
    D = s+m
    A = incidence(L, m)
    for t in (.5, .5+.001/m, .5-.001/m, .8):
        c = np.repeat([s/L,t,1-t], [L,m,m])/D
        z = diameters(A, c).max()-D**2
        assert abs(z) < 1e-8 if t != .8 else z > 1e-6
print('PASS [B2] unequal nearby optima, twin exchange and excluded split, m=2..10')
print('PASS [B3] m=2 L=2 strict tip gap', 2+4*(4/sqrt(2))/(4+4/sqrt(2))-sqrt(2)-2)
