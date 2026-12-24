# Paper statements and their Lean counterparts

This table matches the numbered statements of the paper "The I-Ching table as
an extremal Latin square" with theorems of `IChingGeneral.lean`, and records
where the two statements differ. It was compiled from the index at the head of
the Lean file and the list of statements of the paper; it is a guide for the
reader who wants to compare the two, not a line-by-line audit.

## Conventions of the Lean file

The Lean file treats a code as a subspace of a function space.

| Paper | Lean |
| --- | --- |
| the set of cells, length q² | `G × G`; a word is a function `G × G → ZMod 2` (or into a field `F`) |
| a Latin square L | `L : G → G → G` with `hrow : ∀ u, Bijective (L u)` and `hcol : ∀ v, Bijective (fun u => L u v)` |
| a loop (normalised L) | in addition `e : G`, `hLe : ∀ u, L u e = u`, `heL : ∀ v, L e v = v` |
| the addition table u + v of G = F_2^m | `fun u v => u + v`, `G = Fin m → ZMod 2`; a general group of exponent 2 is given by `hG : ∀ x, x + x = 0` |
| C_L^⊥ (the net code, span of the lines) | `LinearMap.range (wordMap F L)`; a word is A(u) + B(v) + C(L(u,v)) |
| C_L | `LinearMap.ker (lineMatrix F L).transpose.mulVecLin` |
| C_RC^⊥, C_RC | `range (rcWordMap F)`, `ker (rcLineMatrix F)ᵀ.mulVecLin` |
| Hull(C_L) | `(ker (parityMap F)).map (wordMap F L)`, justified by Lemma 4.29 |
| H_2(N_3(L)) | `(ker (sumMap F)).map (wordMap F L)` |
| dimension | `Module.finrank`; equalities are written as `dim + … = …` to avoid subtraction |
| weight | the integer sum `∑ u, ∑ v, (if w (u, v) = 0 then 0 else 1)` |
| h(L) | `Module.finrank (ZMod 2) (loopHom L)`, defined for loops |
| I(L) | the number of ordered intercalates, `(orderedIntercalates L).card` = 4·I(L) |
| Aut(C) | `autSubgroup C : Subgroup (Equiv.Perm X)`, the coordinate permutations mapping C into itself |
| isotopic | bijections `f g h : G ≃ H` with `∀ u v, h (L u v) = L₀ (f u) (g v)` |
| S_q ≀ S_2 | the group `Wr G` defined in the file (triples (b, σ, τ)) |
| G² ⋊ (GL(m,2) × S_3) | the group `RcdGrp G` defined in the file (quadruples (π, T, a, b)) |

In the column "Difference", "same" means: the same statement as in the paper,
up to these conventions.

## Section 2

| Paper | Content | Lean theorems | Difference |
| --- | --- | --- | --- |
| Lemma 2.1 | rank(G Gᵀ) = k − dim Hull(C) | `gram_rank_hull`, `gram_rank_hull'` | over any field; in the form `rank + dim = k` |
| Lemma 2.5 | the kernel of the incidence matrix is the set of words orthogonal to the lines | `code_iff_orth_lines`, `mem_ker_lineMatrix_iff`, `range_iff_orth_code` | only for the net of a Latin square, not for a general incidence structure |
| Proposition 2.6 | labelled 3-nets and Latin squares correspond | `latin_iff_net`, `net_row_col`, `net_row_sym`, `net_col_sym`, `latin_of_net`, `latin_of_net_unique` | a net is a point set P with three label maps a, b, c : P → G; "mutually inverse" is expressed by a bijection and uniqueness |
| Proposition 2.9 | the table u + v is a Latin square | `dyadic_row_bijective`, `dyadic_col_bijective` | for any abelian group |

## Section 3

| Paper | Content | Lean theorems | Difference |
| --- | --- | --- | --- |
| Theorem 3.2 | C_RC is [q², (q−1)², 4], its dual is [q², 2q−1, q]; for q ≥ 3 the minimum weight words of the dual are the 2q rows and columns | `rc_code_finrank`, `rc_range_finrank`, `rc_code_min_distance`, `rc_code_weight_four`, `rc_dual_min_distance`, `rc_dual_min_words`, `rc_dual_min_words_card` | same |
| Lemma 3.4 | the 3q checks have rank 3q − m − 2; the dependencies | `depMap_range`, `depMap_injective`, `rcd_ker_finrank` | same |
| Lemma 3.5 | in characteristic 2 a nonzero dual word has weight ≥ q | `card_le_support`, `rcd_dual_min_distance` | same |
| Theorem 3.6 | C_RCD is [q², q² − 3q + m + 2, 4], its dual is [q², 3q − m − 2, q] | `rcd_code_finrank`, `rcd_range_finrank`, `rcd_dual_min_distance`, `code_min_distance`, `dyadic_weight_four_card` | d = 4 is split into "d ≥ 4 for every C_L" and "there are q²(q−1)/4 words of weight 4" |
| Theorem 3.8 | for q ≥ 3, Aut(C_RC) ≅ S_q ≀ S_2 of order 2(q!)² | `rc_aut_set`, `rc_aut_card`, `rc_code_autSubgroup_card`, `rcMulEquiv`, `rcCodeMulEquiv` | same; the isomorphism is a `MulEquiv` onto `Wr G` |
| Proposition 3.9 | translations, GL(m,2) and S_3 generate a subgroup of Aut(C_RCD) of order 6q²·\|GL(m,2)\| | `form_mem_range`, `rcdHom`, `rcdHom_injective`, `addAut_card` | the inclusion holds over any field and for any group of exponent 2 |
| Theorem 3.10 | if m ≥ 2 and the minimum weight words are the 3q lines, then Aut(C_RCD) ≅ G² ⋊ (GL(m,2) × S_3) | `rcd_aut_iff_two_le`, `aut_form_unique`, `rcdCodeMulEquiv` | the paper states it with a hypothesis; Lean proves the hypothesis, so the statement is unconditional (it is Corollary 4.26) |
| Theorem 3.11 | dim Hull(C_RC) = 2q − 3, dim Hull(C_RCD) = 3q − m − 4 | `rc_hull_dim`, `rcd_hull_dim` | same (m ≥ 1) |

## Section 4

| Paper | Content | Lean theorems | Difference |
| --- | --- | --- | --- |
| Theorem 4.4 (Moorhouse, quoted) and the direct proof after Corollary 4.6 | rank_p N_3 ≥ 3n − 2 − e and the case of equality | `moorhouse_rank_two`, `loopHom_pow_dvd`, `loop_iso_of_hom_dim`, `loopHom_finrank_of_iso` | p = 2 only: the rank formula, 2^h(L) \| q, and equality for q = 2^m. Odd p and the general case of equality are not formalised |
| Corollary 4.5 | dim C_L = q² − 3q + 2 + h(L) | `loop_code_dim` | stated for loops (h(L) is defined for loops) |
| Corollary 4.6 | for q = 2^m, dim C_L ≤ q² − 3q + 2 + m, with equality iff L is isotopic to the table of F_2^m | `latin_code_dim_le`, `latin_cor46` | same, for an arbitrary Latin square |
| Proposition 4.8 | a square in a complete set of MOLS of order 8 is isotopic to the I-Ching table | none | depends on the quoted uniqueness of the projective plane of order 8 |
| Proposition 4.12 | maximising h(L) | (ii) only: `loopHom_le`, `loop_iso_of_hom_dim`, `loopHom_finrank_of_iso` | (i) depends on Moorhouse's theorem for odd p |
| Theorem 4.15 | d(C_L) = 4 iff L has an intercalate; A_4(C_L) = I(L); otherwise d ≥ 6 | `code_min_distance`, `code_weight_even`, `weight_four_iff`, `code_weight_four_iff_intercalate`, `weight_four_card`, `code_weight_ge_six` | A_4 = I in the form 4·A_4 = number of ordered intercalates |
| Corollary 4.16 | A_4(C_RCD) = q²(q−1)/4 | `dyadic_weight_four_card`, `dyadic_intercalates_card` | in the form 4·A_4 = (q² − q)·q |
| Proposition 4.17 | I(L) ≤ q²(q−1)/4, with equality iff L is isotopic to the table of F_2^m | `ordered_intercalates_le`, `weight_four_card`, `prop417_card_iff` | same; m is existentially quantified |
| Lemma 4.20 | the weight formula | `weight_formula` | same |
| Lemma 4.21 | a word of C_L^⊥ of weight < q lies in C_L; its weight is even and ≥ 4 | `weight_ge_of_rows`, `dual_light_mem_hull`, `dual_light_mem_code`, `dual_min_distance_ge_four` | same |
| Theorem 4.23 | for m ≥ 3 there is a Latin square L* with d(C_{L*}^⊥) = 4 | `lstar_row_bijective`, `lstar_col_bijective`, `lstar_weight_four`, `lstar_dual_min_distance`, `lstar_word_mem_hull` | same; in addition the word of weight 4 lies in the hull |
| Theorem 4.24 | d(C_RCD^⊥) = q and the minimum weight words are the 3q lines (q ≥ 4) | `rcd_dual_min_distance`, `rcd_dual_min_words_two_le`, `rcd_dual_min_words_card_two_le` | same (m ≥ 2); the case m = 2 is proved by a separate argument (`rcd_dual_weight_four`) |
| Lemma 4.25 | properties (i)–(iv) of the Walsh transform | `walsh_weight`, `walsh_triple`, `walsh_parseval`, `pm_sum_bound` | stated for an abstract character table; `piChar` supplies it for F_2^m |
| Corollary 4.26 | for m ≥ 2, Aut(C_RCD(m)) ≅ G² ⋊ (GL(m,2) × S_3), of order 6·2^(2m)·∏(2^m − 2^i) | `rcdCodeMulEquiv`, `rcd_aut_order`, `iching_aut_order` | same; the isomorphism is a `MulEquiv` onto `RcdGrp` |
| Theorem 4.27 | for q even, dim Hull(C_L) = rank_2 N_3(L) − 2 = 3q − 4 − h(L) | `hull_finrank`, `loop_hull_dim` | the first equality for any Latin square, the second for loops |
| Lemma 4.29 | F ∈ Hull iff a ≡ b ≡ c (mod 2) | `lemma429`, `hull_iff_parity_zero` | same |
| Proposition 4.30 | max{d(C_L), d(C_L^⊥)} ≤ d(Hull) ≤ min{2q, 3q − 6} | `hull_le_code`, `hull_le_dual`, `two_rows_weight`, `two_rows_mem_hull`, `three_lines_mem_hull`, `three_lines_word_weight` | the ingredients (the two inclusions, and the two words attaining the upper bounds); no minimum-distance function is defined, so there is no single inequality |
| Theorem 4.31 | d(Hull(C_RCD(m))) = 6 for m = 2 and 2q for m ≥ 3; for m ≥ 3 the minimum weight words are the 3·C(q,2) sums of two parallel lines | `rcd_hull_two_min_distance`, `rcd_hull_weight_two`, `rcd_hull_min_distance`, `rcd_hull_min_words`, `rcd_hull_min_words_card` | same |
| Theorem 4.33 (Dougherty, quoted) | (i)–(vii) on the hull and H_p of a k-net | (i) only: `H2_le_hull`, `hull_eq_H2_sup` | for 3-nets and p = 2 |
| Theorem 4.34 | Hull = ⟨H_2, 1_R + 1_C + 1_T⟩; dim Hull − dim H_2 is 0 if q ≡ 2 (mod 4) and h = 1, and 1 otherwise | `hull_eq_H2_sup`, `hull_finrank_H2_mod_four`, `thm434_mod_four_two`, `latin_hull_eq_H2_iff` | for q ≡ 2 (mod 4): `dim Hull + h = dim H_2 + 1` for loops, and "Hull = H_2 iff rank = 3q − 3" for any Latin square |
| Corollary 4.35 | dim H_2 = 3q − 5 if q ≡ 2 (mod 4), and 3q − 5 − h(L) if q ≡ 0 (mod 4) | `latin_H2_dim_mod_four_two`, `H2_dim_mod_four` | the first case for any Latin square, the second for loops |
| the 8 × 8 table | 45, 19, 17, 24, 84, 112, 64512, 3251404800 | `iching_code_dim`, `iching_dual_dim`, `iching_hull_dim`, `iching_dual_min_words_card`, `iching_hull_min_words_card`, `iching_weight_four_card`, `iching_aut_order`, `iching_rc_aut_order` | corollaries of the general theorems for m = 3 |

## Statements proved in Lean beyond the text of the paper

| Content | Lean theorems |
| --- | --- |
| dim C_L, dim C_L^⊥ and dim H_2 are isotopy invariants | `isotopy_range_finrank`, `isotopy_code_finrank`, `isotopy_H2_finrank` |
| Aut(C) = Aut(C^⊥) for every code, over every field | `mem_range_of_orth_ker`, `autSubgroup_ker_eq_range` |
| the explicit form of the automorphisms of C_RCD(m) and its uniqueness | `rcd_aut_iff_two_le`, `aut_form_unique` |
| Theorem 4.34, Step 2, without normalisation | `no_odd_dependency`, `w0_mem_H2_iff_nonconstant` |
| \|GL(m,2)\| = ∏(2^m − 2^i) | `addAut_card` |

## Not formalised

| Item | Reason |
| --- | --- |
| Theorem 4.4 for odd p and its general case of equality; Theorem 4.11 | quoted |
| Proposition 4.8 | depends on the uniqueness of the projective plane of order 8 |
| Proposition 4.12 (i) | depends on Moorhouse's theorem for odd p |
| Theorem 4.33 (ii)–(vii) | quoted |
| Proposition 4.30 as one inequality | only its ingredients, see the table |
| the remarks | not statements to be proved |
| numerical examples other than the 8 × 8 table | finite computations or quoted classifications |
