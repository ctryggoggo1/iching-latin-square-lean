# Lean 4 formalisation of "The I-Ching table as an extremal Latin square"

This repository contains a Lean 4 formalisation of the results proved in

> Jon-Lark Kim, *The I-Ching table as an extremal Latin square: dimension,
> minimum weight and hulls of binary codes*,
> [arXiv:2612.42922](https://arxiv.org/abs/2612.42922).

The version of this repository described in the paper (release `v1.0.0`) is
archived at <https://doi.org/10.5281/zenodo.25661056>.

The numbered statements of Sections 2–4 of the paper whose proofs are given in
the paper are formalised in the single file `IChingGeneral.lean`. Results that
the paper quotes from the literature are not formalised; see "Scope" below.

## Files

| File | Contents |
| --- | --- |
| `IChingGeneral.lean` | the formalisation (about 13,800 lines, `import Mathlib`, namespace `IChingGeneral`) |
| `Axioms.lean` | `#print axioms` for 101 main theorems |
| `CORRESPONDENCE.md` | paper statement ↔ Lean theorem, with the differences between the two |
| `REMOVED.md` | the 35 superseded declarations removed from the development file |
| `computations/verify_computations.py` | recomputes the numerical statements of the paper (examples, tables, the squares $L^*$, order 6); `verify_computations.out` is its output |
| `lean-toolchain`, `lakefile.toml` | Lean and Mathlib versions |

## Versions

| | |
| --- | --- |
| Lean | Lean 4 v4.34.0 (`leanprover/lean4:v4.34.0`) |
| Mathlib | tag `v4.34.0`, commit `5ed2965256430c3649e86755f9576b54eca72435` |

## Building

Install Lean through [elan](https://github.com/leanprover/elan). Then, in this
directory:

```
lake exe cache get
lake build
lake build Axioms
```

The first command downloads the precompiled Mathlib, the second checks
`IChingGeneral.lean`, and the third prints the axioms used by the 101 theorems
listed in `Axioms.lean`.

## Numerical statements

The examples and tables of the paper are not part of the Lean formalisation.
They can be recomputed with

```
python3 computations/verify_computations.py
```

(Python 3.9+ and NumPy, a few seconds). The script prints PASS or FAIL for each
statement; the methods are described at the head of the file. The sample of
random Latin squares of order 8 is generated with a fixed seed.

## What the check means

Lean guarantees that each Lean statement in the file is proved. It does not
guarantee that a Lean statement says the same thing as the corresponding
statement of the paper; that comparison is the purpose of
`CORRESPONDENCE.md`, and it has to be made by a human reader.

The file contains no `sorry`, no `native_decide` and no `axiom` declaration.
The expected output of `Axioms.lean` mentions only the three standard axioms
`propext`, `Classical.choice` and `Quot.sound` (five of the 101 theorems use
fewer). The names `sorryAx`, `Lean.ofReduceBool` and `Lean.trustCompiler` must
not occur.

## Scope

Formalised, among others:

* the case p = 2 of Moorhouse's theorem in the form used in the paper (rank
  formula, 2^h(L) divides q, and the case of equality for q = 2^m), and
  Corollaries 4.5 and 4.6;
* Theorems 3.2, 3.6, 3.8, 3.11 and Corollary 4.26, including the two group
  isomorphisms;
* Theorems 4.15, 4.23, 4.24, 4.27, 4.31, 4.34, Propositions 4.17 and
  Corollary 4.35;
* the parameters of the 8 × 8 table (m = 3).

Not formalised:

* results quoted from the literature: Moorhouse's theorem for odd p and its
  general case of equality, Dougherty's theorem (ii)–(vii), the uniqueness of
  the projective plane of order 8 used in Proposition 4.8, and
  Proposition 4.12 (i);
* the remarks, and the numerical examples other than the parameters of the
  8 × 8 table.

Two statements are formalised in a restricted or decomposed form: Lemma 2.5
for the nets of Latin squares only, and Proposition 4.30 through its
ingredients rather than as one inequality between minimum distances.

## Use of AI tools

The Lean code was drafted with Claude Fable 5.2 (Anthropic) and compiled and
debugged with Claude Code (Anthropic, model Claude Opus 5.6). The author has
checked the mathematical content and takes full responsibility for it. The
correctness of the formalised statements is established by the Lean kernel and
does not depend on how the code was written.




