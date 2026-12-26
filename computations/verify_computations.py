#!/usr/bin/env python3
"""
Reproduces the numerical statements of the paper

    J.-L. Kim, "The I-Ching table as an extremal Latin square: dimension,
    minimum weight and hulls of binary codes".

Every check prints PASS or FAIL together with the value computed here and the
value stated in the paper.  Requirements: Python 3.9+ and NumPy.  Run time is
a few seconds.

Conventions.  A Latin square L of order q is a list of q rows.  The cell (u, v)
is coordinate u*q + v, and a binary word of length q^2 is a Python integer
used as a bit mask.  C_L^perp is the span of the 3q lines (rows, columns,
symbol classes), and C_L is its dual.

Methods.
  * Ranks, hulls and H_2 are computed by Gaussian elimination over GF(2).
  * For q <= 8 the code C_L^perp has dimension at most 22, so all its words
    are enumerated; the weight distribution of C_L is then obtained from the
    MacWilliams identity in exact integer arithmetic.
  * For q = 16, 32 the words of weight 4 of C_L^perp are found without
    enumeration: by Lemma 4.21 a nonzero word of weight < q has even weight
    >= 4 and a word of weight 4 is an intercalate, so it suffices to test
    which intercalates of L lie in the span of the lines.
"""
import itertools
import random
import sys
from math import comb

import numpy as np

RESULTS = []


def check(name, got, expected):
    ok = got == expected
    RESULTS.append(ok)
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: computed {got}"
          + ("" if ok else f", paper {expected}"))


# ---------------------------------------------------------------- GF(2) tools
def echelon(vectors):
    """Basis of the span; every later element avoids the leading bits of the
    earlier ones, so one pass of `reduce` decides membership."""
    basis = []
    for v in vectors:
        for b in basis:
            v = min(v, v ^ b)
        if v:
            basis.append(v)
    return basis


def reduce(v, basis):
    for b in basis:
        v = min(v, v ^ b)
    return v


def left_kernel(images):
    """All index masks c with XOR of images[i], i in c, equal to 0 (a basis)."""
    basis, kernel = [], []
    for i, v in enumerate(images):
        c = 1 << i
        for bv, bc in basis:
            if v ^ bv < v:
                v ^= bv
                c ^= bc
        if v:
            basis.append((v, c))
        else:
            kernel.append(c)
    return kernel


def popcount64(a):
    if hasattr(np, "bitwise_count"):
        return np.bitwise_count(a).astype(np.int64)
    table = np.array([bin(i).count("1") for i in range(1 << 16)], dtype=np.int64)
    out = np.zeros(a.shape, dtype=np.int64)
    for s in (0, 16, 32, 48):
        out += table[((a >> np.uint64(s)) & np.uint64(0xFFFF)).astype(np.int64)]
    return out


def span_words(basis):
    """All 2^k words of the span, as a uint64 array (length <= 64)."""
    words = np.zeros(1, dtype=np.uint64)
    for b in basis:
        words = np.concatenate([words, words ^ np.uint64(b)])
    return words


def weight_distribution(basis, n):
    w = popcount64(span_words(basis))
    assert len(w) == 1 << len(basis)
    return [int(x) for x in np.bincount(w, minlength=n + 1)]


def macwilliams(dist, n):
    """Weight distribution of the dual code."""
    size = sum(dist)
    out = []
    for j in range(n + 1):
        total = 0
        for i, b in enumerate(dist):
            if b:
                k = sum((-1) ** s * comb(i, s) * comb(n - i, j - s)
                        for s in range(max(0, j - (n - i)), min(i, j) + 1))
                total += b * k
        assert total % size == 0
        out.append(total // size)
    return out


def min_weight(dist):
    d = next(i for i in range(1, len(dist)) if dist[i])
    return d, dist[d]


# ------------------------------------------------------------ Latin squares
def cell(q, u, v):
    return 1 << (u * q + v)


def lines(L):
    q = len(L)
    rows = [sum(cell(q, u, v) for v in range(q)) for u in range(q)]
    cols = [sum(cell(q, u, v) for u in range(q)) for v in range(q)]
    syms = [sum(cell(q, u, v) for u in range(q) for v in range(q) if L[u][v] == t)
            for t in range(q)]
    return rows, cols, syms


def is_latin(L):
    q = len(L)
    return (all(sorted(r) == list(range(q)) for r in L)
            and all(sorted(L[u][v] for u in range(q)) == list(range(q))
                    for v in range(q)))


def intercalates(L):
    """All intercalates, as bit masks."""
    q = len(L)
    out = []
    for u in range(q):
        for u2 in range(u + 1, q):
            pos = {L[u][v]: v for v in range(q)}
            for v in range(q):
                v2 = pos[L[u2][v]]          # L[u][v2] = L[u2][v]
                if v < v2 and L[u][v] == L[u2][v2]:
                    out.append(cell(q, u, v) | cell(q, u, v2)
                               | cell(q, u2, v) | cell(q, u2, v2))
    return out


def invariants(L):
    q = len(L)
    rows, cols, syms = lines(L)
    all_lines = rows + cols + syms
    dual = echelon(all_lines)
    rank = len(dual)
    # hull = words of C_L^perp orthogonal to every line
    images = [sum(1 << j for j, l in enumerate(all_lines)
                  if bin(b & l).count("1") & 1) for b in dual]
    hull = []
    for c in left_kernel(images):
        x = 0
        for i in range(rank):
            if c >> i & 1:
                x ^= dual[i]
        hull.append(x)
    h2 = echelon([cls[0] ^ l for cls in (rows, cols, syms) for l in cls[1:]])
    return dict(q=q, rank=rank, h=3 * q - 2 - rank, dual=dual,
                hull=echelon(hull), H2=h2, lines=all_lines)


def dyadic(m):
    return [[u ^ v for v in range(1 << m)] for u in range(1 << m)]


def cyclic(n):
    return [[(u + v) % n for v in range(n)] for u in range(n)]


def direct_product_z4_z2():
    el = [(a, b) for a in range(4) for b in range(2)]
    idx = {e: i for i, e in enumerate(el)}
    return [[idx[((a + c) % 4, (b + d) % 2)] for (c, d) in el] for (a, b) in el]


def group_table(gens, mul, identity):
    el = [identity]
    for g in el:
        for s in gens:
            p = mul(g, s)
            if p not in el:
                el.append(p)
    idx = {e: i for i, e in enumerate(el)}
    return [[idx[mul(a, b)] for b in el] for a in el]


def dihedral_d4():
    mul = lambda a, b: tuple(a[b[i]] for i in range(4))
    return group_table([(1, 2, 3, 0), (0, 3, 2, 1)], mul, (0, 1, 2, 3))


def quaternion_q8():
    # (sign, unit) with units 1, i, j, k
    t = {(0, 0): (1, 0), (0, 1): (1, 1), (0, 2): (1, 2), (0, 3): (1, 3),
         (1, 0): (1, 1), (1, 1): (-1, 0), (1, 2): (1, 3), (1, 3): (-1, 2),
         (2, 0): (1, 2), (2, 1): (-1, 3), (2, 2): (-1, 0), (2, 3): (1, 1),
         (3, 0): (1, 3), (3, 1): (1, 2), (3, 2): (-1, 1), (3, 3): (-1, 0)}

    def mul(a, b):
        s, u = t[(a[1], b[1])]
        return (a[0] * b[0] * s, u)
    return group_table([(1, 1), (1, 2)], mul, (1, 0))


def symmetric_s3():
    mul = lambda a, b: tuple(a[b[i]] for i in range(3))
    return group_table([(1, 2, 0), (1, 0, 2)], mul, (0, 1, 2))


N2 = [[4, 2, 7, 3, 0, 1, 6, 5], [5, 0, 2, 7, 4, 6, 3, 1], [0, 1, 5, 6, 7, 3, 4, 2],
      [2, 3, 6, 0, 5, 4, 1, 7], [3, 6, 4, 5, 1, 2, 7, 0], [1, 5, 3, 4, 2, 7, 0, 6],
      [7, 4, 0, 1, 6, 5, 2, 3], [6, 7, 1, 2, 3, 0, 5, 4]]


def lstar(m):
    """The square L* of Theorem 4.23: the dyadic table with the intercalate on
    rows and columns {0, a} swapped, where a lies outside the subgroup K of
    index 2 (here K = vectors with top bit 0, a = top bit)."""
    L = dyadic(m)
    a = 1 << (m - 1)
    L[0][0] = L[a][a] = a
    L[0][a] = L[a][0] = 0
    return L, a


# ------------------------------------------------------------------- checks
def order_four():
    print("\n== Order 4: Example 3.7, Table 1, Remark 4.22, Example 4.32 ==")
    q, n = 4, 16
    rows, cols, _ = lines(dyadic(2))
    rc_dual = echelon(rows + cols)
    check("C_RC(2) weight distribution (Example 3.7)",
          macwilliams(weight_distribution(rc_dual, n), n),
          [1, 0, 0, 0, 36, 0, 96, 0, 246, 0, 96, 0, 36, 0, 0, 0, 1])
    paper = {"dyadic": dict(h=2, rank=8, k=8, d=4, A4=12, kd=8, dd=4, hull=6),
             "Z4": dict(h=1, rank=9, k=7, d=4, A4=4, kd=9, dd=4, hull=7)}
    for name, L in (("dyadic", dyadic(2)), ("Z4", cyclic(4))):
        inv = invariants(L)
        dd = weight_distribution(inv["dual"], n)
        cd = macwilliams(dd, n)
        got = dict(h=inv["h"], rank=inv["rank"], k=n - inv["rank"],
                   d=min_weight(cd)[0], A4=cd[4], kd=inv["rank"],
                   dd=min_weight(dd)[0], hull=len(inv["hull"]))
        check(f"Table 1, {name}", got, paper[name])
        check(f"A_4(C_L) = I(L), {name}", cd[4], len(intercalates(L)))
        if name == "dyadic":
            wd = [1, 0, 0, 0, 12, 0, 64, 0, 102, 0, 64, 0, 12, 0, 0, 0, 1]
            check("C_RCD(2) weight distribution (Example 3.7)", cd, wd)
            check("C_RCD(2)^perp weight distribution (Example 3.7)", dd, wd)
        words = [int(w) for w in span_words(inv["dual"]) if bin(int(w)).count("1") == 4]
        nl = sum(w in inv["lines"] for w in words)
        ni = sum(w in set(intercalates(L)) for w in words)
        odd = sum(any(bin(w & l).count("1") & 1 for l in inv["lines"])
                  for w in words if w not in inv["lines"])
        exp = (12, 12, 0, 0) if name == "dyadic" else (28, 12, 4, 12)
        check(f"Remark 4.22, {name}: (weight-4 words of the dual, lines, "
              "intercalates, others meeting a line oddly)",
              (len(words), nl, ni, odd), exp)
        hd = min_weight(weight_distribution(inv["hull"], n))[0]
        check(f"Example 4.32, d(Hull), {name}", hd, 6 if name == "dyadic" else 4)
        if name == "Z4":
            check("Z4: C_L self-orthogonal (dim Hull = dim C_L)",
                  len(inv["hull"]), n - inv["rank"])


def order_eight():
    print("\n== Order 8: Table 2, Examples 4.18 and 4.32, Remark 4.39 ==")
    q, n = 8, 64
    squares = [("N2 loop", N2), ("Z8", cyclic(8)), ("Z4xZ2", direct_product_z4_z2()),
               ("D4", dihedral_d4()), ("Q8", quaternion_q8()), ("F_2^3", dyadic(3))]
    # h, rho3, rank, k, d, A_d = I(L), dim H2, dim Hull
    table2 = {"N2 loop": (0, 7, 22, 42, 6, 0, 19, 20), "Z8": (1, 6, 21, 43, 4, 16, 18, 19),
              "Z4xZ2": (2, 5, 20, 44, 4, 48, 17, 18), "D4": (2, 5, 20, 44, 4, 80, 17, 18),
              "Q8": (2, 5, 20, 44, 4, 16, 17, 18), "F_2^3": (3, 4, 19, 45, 4, 112, 16, 17)}
    hull_min = {"Z8": 156, "Z4xZ2": 124, "F_2^3": 84, "N2 loop": 136}
    for name, L in squares:
        assert is_latin(L)
        inv = invariants(L)
        dd = weight_distribution(inv["dual"], n)
        cd = macwilliams(dd, n)
        d, Ad = min_weight(cd)
        I = len(intercalates(L))
        got = (inv["h"], q - 1 - inv["h"], inv["rank"], n - inv["rank"], d,
               I, len(inv["H2"]), len(inv["hull"]))
        check(f"Table 2, {name}", got, table2[name])
        check(f"  {name}: A_4(C_L) = I(L)", cd[4], I)
        check(f"  {name}: d(C_L^perp)", min_weight(dd)[0], 8)
        rows, cols, syms = inv["lines"][:q], inv["lines"][q:2 * q], inv["lines"][2 * q:]
        wts = {(L[u][v] == t): set() for u in range(q) for v in range(q) for t in range(q)}
        for u in range(q):
            for v in range(q):
                for t in range(q):
                    wts[L[u][v] == t].add(bin(rows[u] ^ cols[v] ^ syms[t]).count("1"))
        check(f"  {name}: weight of 1_R + 1_C + 1_T (concurrent, not concurrent)",
              (wts[True], wts[False]), ({22}, {18}))
        if name == "N2 loop":
            check("  Example 4.18: A_6 of C_L", cd[6], 296)
            check("  Example 4.18: dual parameters [64, k, d]",
                  (inv["rank"], min_weight(dd)[0]), (22, 8))
        if name in hull_min:
            check(f"  Example 4.32, {name}: (d(Hull), number of minimum weight words)",
                  min_weight(weight_distribution(inv["hull"], n)), (16, hull_min[name]))


def lstar_checks():
    print("\n== The square L* of Theorem 4.23 (q = 8, 16, 32) and Example 4.32 ==")
    for m, rank in ((3, 20), (4, 43), (5, 90)):
        L, a = lstar(m)
        q = 1 << m
        assert is_latin(L)
        inv = invariants(L)
        check(f"q = {q}: 2-rank of the net of L*", inv["rank"], rank)
        swapped = cell(q, 0, 0) | cell(q, 0, a) | cell(q, a, 0) | cell(q, a, a)
        inside = [w for w in intercalates(L) if reduce(w, inv["dual"]) == 0]
        check(f"q = {q}: (number of intercalates of L* in the span of the lines, "
              "the only one is the swapped intercalate)",
              (len(inside), inside == [swapped]), (1, True))
        if m == 3:
            dd = weight_distribution(inv["dual"], 64)
            check("q = 8: (d, A_d) of the dual of L*, by full enumeration",
                  min_weight(dd), (4, 1))
            check("q = 8: (d, A_d) of Hull(C_L*), by full enumeration",
                  min_weight(weight_distribution(inv["hull"], 64)), (4, 1))
            check("q = 8: the hull word of weight 4 is the swapped intercalate",
                  reduce(swapped, inv["hull"]), 0)


def random_latin_square(q, rng):
    """Random Latin square by row-by-row randomized backtracking (not uniform)."""
    L = []

    def fill_row(used_cols):
        row = []

        def rec(v):
            if v == q:
                return True
            choices = [s for s in range(q) if s not in row and s not in used_cols[v]]
            rng.shuffle(choices)
            for s in choices:
                row.append(s)
                if rec(v + 1):
                    return True
                row.pop()
            return False
        return row if rec(0) else None

    while len(L) < q:
        used = [{L[u][v] for u in range(len(L))} for v in range(q)]
        row = fill_row(used)
        if row is None:          # cannot happen for a Latin rectangle; kept for safety
            L = []
            continue
        L.append(row)
    return L


def random_squares(count=60, seed=2026):
    print(f"\n== {count} random Latin squares of order 8 (seed {seed}) ==")
    rng = random.Random(seed)
    ds, ranks = [], []
    for _ in range(count):
        L = random_latin_square(8, rng)
        assert is_latin(L)
        inv = invariants(L)
        ranks.append(inv["rank"])
        ds.append(min_weight(weight_distribution(inv["dual"], 64))[0])
    print("   2-ranks occurring:", sorted(set(ranks)))
    check("d(C_L^perp) for all sampled squares", sorted(set(ds)), [8])


def reduced_squares(n):
    out = []
    L = [list(range(n))] + [[r] + [None] * (n - 1) for r in range(1, n)]

    def rec(r, c):
        if r == n:
            out.append(tuple(tuple(row) for row in L))
            return
        if c == n:
            rec(r + 1, 1)
            return
        for s in range(n):
            if s not in L[r][:c] and all(L[i][c] != s for i in range(r)):
                L[r][c] = s
                rec(r, c + 1)
                L[r][c] = None
    rec(1, 1)
    return out


def reduced_isotopes(L, perms):
    """All reduced squares isotopic to L: choose the row that becomes the first
    row and a permutation of the columns; the symbols and the remaining rows
    are then forced."""
    A0 = np.array(L)
    n = A0.shape[0]
    out = set()
    A = np.transpose(A0[:, perms], (1, 0, 2))            # (n!, n, n)
    for i in range(n):
        gamma = np.argsort(A[:, i, :], axis=1)           # symbol relabelling
        B = np.take_along_axis(np.repeat(gamma[:, None, :], n, axis=1), A, axis=2)
        order = np.argsort(B[:, :, 0], axis=1)
        B = np.take_along_axis(B, order[:, :, None], axis=1)
        out.update(b.tobytes() for b in B.astype(np.int8))
    return out


def has_subsquare(L, k):
    n = len(L)
    for R in itertools.combinations(range(n), k):
        for C in itertools.combinations(range(n), k):
            if len({L[u][v] for u in R for v in C}) == k:
                return True
    return False


def has_transversal(L):
    n = len(L)

    def rec(u, cols, syms):
        if u == n:
            return True
        return any(rec(u + 1, cols | {v}, syms | {L[u][v]})
                   for v in range(n) if v not in cols and L[u][v] not in syms)
    return rec(0, frozenset(), frozenset())


def order_six():
    print("\n== Order 6: Example 4.36 ==")
    n = 6
    reduced = reduced_squares(n)
    check("number of reduced Latin squares of order 6", len(reduced), 9408)
    perms = np.array(list(itertools.permutations(range(n))))
    key = lambda L: np.array(L, dtype=np.int8).tobytes()
    seen, classes = set(), []
    for L in reduced:
        if key(L) in seen:
            continue
        orbit = reduced_isotopes(L, perms)
        seen |= orbit
        classes.append((L, orbit))
    check("number of isotopy classes", len(classes), 22)
    check("the classes cover all reduced squares", len(seen), 9408)
    rows = []
    for L, orbit in classes:
        L = [list(r) for r in L]
        inv = invariants(L)
        rows.append(dict(h=inv["h"], rank=inv["rank"], H2=len(inv["H2"]),
                         hull=len(inv["hull"]), sub=has_subsquare(L, 3),
                         trans=has_transversal(L), orbit=orbit))
    exc = [r for r in rows if r["h"] == 1]
    check("classes with h(L) = 1", len(exc), 6)
    check("h = 1  <=>  rank 15  <=>  subsquare of order 3  <=>  Hull = H_2",
          all((r["h"] == 1) == (r["rank"] == 15) == r["sub"] == (r["hull"] == r["H2"])
              for r in rows), True)
    check("dim H_2 over the 22 classes", sorted({r["H2"] for r in rows}), [13])
    check("dim C_2(N_3) over the 22 classes",
          sorted((r["rank"] for r in rows)), [15] * 6 + [16] * 16)
    check("dim Hull in the other sixteen classes",
          sorted({r["hull"] for r in rows if r["h"] == 0}), [14])
    check("transversals in the six exceptional classes",
          [r["trans"] for r in exc], [False] * 6)

    def class_of(L):
        red = next(iter(reduced_isotopes(L, perms)))
        return next(i for i, r in enumerate(rows) if red in r["orbit"])
    exc_idx = {i for i, r in enumerate(rows) if r["h"] == 1}
    check("Z_6 and S_3 lie in exceptional classes",
          (class_of(cyclic(6)) in exc_idx, class_of(symmetric_s3()) in exc_idx),
          (True, True))


def small_ranks():
    print("\n== Remark 4.7: 2-ranks of the dyadic 3-nets ==")
    check("rank_2 N_3 for q = 4, 8, 16",
          [invariants(dyadic(m))["rank"] for m in (2, 3, 4)], [8, 19, 42])


if __name__ == "__main__":
    order_four()
    order_eight()
    lstar_checks()
    random_squares()
    order_six()
    small_ranks()
    print(f"\n{sum(RESULTS)} of {len(RESULTS)} checks passed.")
    sys.exit(0 if all(RESULTS) else 1)
