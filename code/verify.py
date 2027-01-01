"""Independent full Laplacian check, including all edge deletions."""
import os
for name in ('OPENBLAS_NUM_THREADS', 'OMP_NUM_THREADS', 'MKL_NUM_THREADS'):
    os.environ[name] = '1'
import numpy as np
from math import sqrt


def incidence(L, m):
    A = np.zeros((L+2*m, L+2*m-1))
    edge, vertex = 0, 2
    for n in (L, m, m):
        u = 0
        for j in range(n):
            v = 1 if j == n-1 else vertex
            vertex += v != 1
            A[edge, u], A[edge, v] = 1, -1
            edge, u = edge+1, v
    return A


def diameters(A, c):
    pieces = c[:, None, None] * A[:, :, None] * A[:, None, :]
    H = np.linalg.pinv(pieces.sum(axis=0)-pieces, hermitian=True)
    diag = np.diagonal(H, axis1=1, axis2=2)
    return (diag[:, :, None]+diag[:, None, :]-2*H).max(axis=(1, 2))


def run():
    rng = np.random.default_rng(150)
    count = 0
    print('m L long_error short_minus_target')
    for m in range(2, 7):
        for L in range(m, 2*m+5):
            A = incidence(L, m)
            s = sqrt(L*(L-1))
            D = s+m
            c = np.r_[np.full(L, s/L), np.full(2*m, .5)]/D
            delta = diameters(A, c)-D**2
            err = abs(delta[:L]).max()
            assert err < 1e-9
            assert np.all(delta[L:] < -1e-9) if L >= 2*m-1 else np.all(delta[L:] > 1e-9)
            print(m, L, '%.4e %.9f' % (err, delta[L:].max()))
            for _ in range(225):
                z = rng.uniform(.02, 1, len(A))
                assert diameters(A, z/z.sum()).max() >= D**2-1e-8
                count += 1
    print('PASS full pseudoinverses, random allocations', count, 'violations 0')


if __name__ == '__main__':
    run()
