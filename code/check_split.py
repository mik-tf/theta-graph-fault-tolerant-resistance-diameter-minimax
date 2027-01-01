"""A noncentral optimum on Theta(3,2,2), by rational enclosures."""
from fractions import Fraction as Q

# In scaled units the optimum is sqrt(6)+2. Enclose the long arc
# from above and the objective from below using one rational bound.
s0 = Q(12, 5)
assert s0**2 < 6
t = Q(2, 5)
b, c = 1/t, 1/(1-t)
H = 2*(b+c)
# Enumerate vertices as distances from either pole after a long cut.
r = (0, b, 2*b, 2*b+c)
assert max(x*(H-x)/H for x in r) == 2
assert H/4 < s0+2
# Either short cut, using the continuous upper bound on the cycle.
assert b+(9/s0+2*c)/4 < s0+2
assert c+(9/s0+2*b)/4 < s0+2
print('PASS Theta(3,2,2) split 2/5 and 3/5: pole eccentricity 2, both short cuts slack')


def certify_window(L, m):
    """Endpoint sufficiency by convexity, necessity by a vertex crossing."""
    assert L >= 2*m >= 4
    a = Q(m-1, 2*m-1)
    # For t <= 1/2, the last interior vertex exceeds the shorter
    # arc exactly when (m-1)(1-t)-mt > 0. Its slope is negative.
    assert (m-1)*(1-a) == m*a and 1-2*m < 0
    for t in (a, 1-a):
        b, c = 1/t, 1/(1-t)
        H = m*(b+c)
        # Measure both arcs from the same pole.
        assert max(j*d*(H-j*d)/H for d in (b, c) for j in range(m+1)) == m
        # H/4 < m+s. Square only nonnegative quantities.
        assert 0 <= H/4-m and (H/4-m)**2 < L*(L-1)
        for broken, intact in ((b, c), (c, b)):
            # 4W + m*intact - 4m < 4s - T = L(3L-4)/s.
            rhs = 4*(m-1)*broken + m*intact - 4*m
            assert rhs > 0 and rhs**2*(L-1) < L*(3*L-4)**2


count = 0
for m in range(2, 26):
    for L in range(2*m, max(45, 2*m+11)+1):
        certify_window(L, m)
        count += 1
print(f'PASS {count} graphs m=2..25 L=2m..max(45,2m+11): '
      '[(m-1)/(2m-1),m/(2m-1)], both endpoints, strict short bounds, '
      'outside excluded by last interior vertex')


def threshold_sign(m, t):
    """Sign of b(t)-D after multiplication by t*(m*s+L^2*(1-t))."""
    L = 2*m-1
    d = L*(L-1)
    u = m-1-m*t
    a = u*L**2*(1-t) - m*t*d + m*L**2*t
    b = m*u - t*L**2*(1-t)
    if a*b >= 0:
        return (a+b > 0) - (a+b < 0)
    delta = a*a - d*b*b
    return ((delta > 0) - (delta < 0)) * (1 if a > 0 else -1)


for m in range(2, 26):
    L = 2*m-1
    assert L**3 < (L+1)**2*(L-1)  # T < L+1
    assert threshold_sign(m, Q(m-1, L)) == 1
    assert threshold_sign(m, Q(1, 2)) == -1
print('PASS m=2..25 L=2m-1: arc gap below one, '
      'b((m-1)/(2m-1)) > D > b(1/2)')
