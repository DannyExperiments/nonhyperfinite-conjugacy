"""Exact sanity checks of the worked lattice example."""
from fractions import Fraction as Q
from itertools import product

v = (Q(1, 3), Q(1, 4))
w = (Q(5, 6), Q(1, 4))


def shear(point):
    x, y = point
    return x + 2*y, y


def point(shift, height, lift):
    return tuple(z + height*x for z, x in zip(shift, lift))


assert shear(v) == w
for a, b, height in product(range(-4, 5), repeat=3):
    assert shear(point((a, b), height, v)) == point((a + 2*b, b), height, w)
    assert point((a, b), height, v) == point(
        (a - 3*height, b + 2*height), height, (v[0] + 3, v[1] - 2)
    )

# A determinant-one real matrix can still fail the height-zero test.
assert (Q(1, 2), Q(0)) not in tuple(product(range(-1, 2), repeat=2))
print("Verified 729 exact slice transports and changes of lift.")
print("The rational example illustrates conjugacy and may have stabilizers.")
