import Mathlib

/-!
# General lemmas from "The I-Ching table as an extremal Latin square"

(The statement numbers are those of the paper.  This is the release version of
the file: development version v88 with the superseded statements removed.)

This file needs Mathlib.  It proves, for an arbitrary elementary abelian
2-group `G` (every `m` at once) or an arbitrary Latin square, the algebraic
steps of the following results of the paper:

* Proposition 2.9   : the dyadic table `L(u,v) = u + v` is a Latin square;
* Lemma 3.4         : the dependencies among the row, column and dyadic checks;
* Lemma 3.5         : every nonzero dual word has weight `≥ q` (`card_le_support`);
* Theorem 3.6 / Corollary 4.16 : the cells `(u,v),(u+a,v),(u,v+a),(u+a,v+a)`
                      form an intercalate of the dyadic table;
* Proposition 3.9   : translations permute the dyadic diagonals;
* Lemma 4.21 / 4.29 : the sum of a dual codeword along a row;
* Theorem 4.34, Step 2 : a normalised dependency of a loop is a homomorphism.
* Lemma 4.29 (columns) : `col_sum`, `col_sum_even`;
* Theorem 4.15 (one direction) : an intercalate is a codeword (`intercalate_orthogonal`);
* Lemma 4.20         : the weight formula (`weight_formula`);
* Theorem 4.23       : its arithmetic (`weight_formula_cex`).
* Lemma 4.29 (complete) : `symbol_sum`, `symbol_sum_even`, `hull_parity_criterion`;
* Theorem 4.15 (pairing step of the converse) : `rectangle_pairs_off`;
* Proposition 4.17 (counting step) : `intercalate_unique_column`;
* Theorem 3.2        : `weight_formula_rc`;
* Proposition 3.9    : `shear_label`, `diagonal_map`;
* Theorem 4.34, Step 2 (completed) : `half_count`.
* Theorem 4.27 (Gram matrix) : `gram_row_col`, `gram_row_sym`, `gram_col_sym`,
                      `gram_row_row`, `gram_row_self`;
* Theorem 4.15 (rows and columns) : `line_second_cell`;
* Theorem 3.2 (minimum weight) : `rc_min_weight`;
* Lemma 4.25 (i)     : `walsh_weight`;
* Remark 4.3 (ii)    : `subsquare_dependency`;
* Lemma 4.21         : `row_even_of_missing_row`;
* Proposition 4.17 (equality case) : `involutions_commute`;
* Theorem 4.24 (character sum estimate, assuming the Walsh identities of
  Lemma 4.25) : `walsh_step1`, `dyadic_dual_min_weight`, `step3_count`, `two_factor`;
* Theorem 4.31 (arithmetic) : `weight_ge_of_T`, `hull_last_case`.
* Theorem 4.23 (the square `L*`) : `lstar`, `lstar_row_bijective`,
                      `lstar_col_bijective`, `lstar_z`;
* Theorem 4.15 (the rectangle) : `weight_four_rectangle`;
* Lemma 4.25 (iv)    : `pm_sum_bound`.
* Lemma 4.25 (ii), (iii) from a character table : `walsh_triple`, `walsh_parseval`;
* Theorem 4.24, Steps 1 and 2 from a character table :
                      `dyadic_dual_min_weight_of_characters`, `walsh_three_characters`;
* Proposition 4.17 (equality case) : `regular_of_abelian_transitive`.
* The character table of `Z/2` : `zmod2Char`, `zmod2Char_mul`, `zmod2Char_col`;
* Lemma 4.25 (iv), equality : `pm_sum_eq_card`;
* Proposition 4.17 (associativity) : `assoc_of_translations_closed`.
* Theorem 4.23 (completed) : `lstar_z_sum`, `lstar_weight_four`;
* Theorem 4.24, Step 3 : `pm_sum_one_defect`.
* Theorem 4.24, Step 3 (one character; the word is a line) :
  `walsh_one_character`, `diagonal_of_defect`, `row_of_defect`, `column_of_defect`;
* Proposition 4.17 (equality case, complete at the level of the loop) :
  `translations_commute`, `assoc_of_commuting_translations`,
  `prop417_elementary_abelian`.
* Theorem 4.24, Step 3 (equality forces a character) : `triple_bound_eq`,
  `walsh_step3_character`.
* Proposition 4.17 (the bound and the case of equality) : `ordered_intercalates_le`,
  `involutions_of_intercalates`, `prop417_equality`, `dyadic_every_triple`;
* Theorem 4.31 (arithmetic) : `hull_case_one`, `hull_case_minus`.
* Proposition 4.17 (counting step, complete statement) : `every_triple_of_card`,
  `prop417_of_card`;
* Theorem 4.24 Step 3 (back from Walsh coefficients) : `pm_eq_character`,
  `pm_one_defect_character`, `indicator_of_sign`, `line_complement_heavier`.
* Theorem 4.24 Step 3 (assembled over `ℤ`) : `abs_eq_of_sq_eq`, `pm_abs_character`,
  `character_of_sq`, `pm_abs_one_defect`, `step3_of_character`.
* Theorem 4.24 Step 3 (the word is a line; the cases where `g` or `h` is the
  character) : `step3_line_of_character`, `step3_of_character_g`,
  `step3_of_character_h`.
* Theorem 4.24 (weight `q` forces a line, in one statement) : `step3_character_int`,
  `thm424_character`, `thm424_line`.
* Theorem 4.24 (classification of the words of weight `q`) : `thm424_classification`;
* The character table of `Z/2` is `±1`-valued : `zmod2Char_pm`.
* The character table of `F_2^m` for every `m` : `piChar`, `piChar_pm`, `piChar_mul`,
  `piChar_col`, `piChar_row`, `pi_card`, `pi_add_self`;
* Theorem 4.24 for every `m ≥ 3` without hypotheses : `dyadic_weight_q`.
* Theorem 4.31 (parities of `a, b, c`) : `char_sum`, `sum_defect`, `count_of_character`,
  `count_of_defect`, `defect_count_odd`;
* Theorem 4.31 (the case of two characters) : `abs_le_sub_four`, `two_characters_T`,
  `hull_case_two`, `thm431_two_characters`.
* Theorem 4.31 (the cases of three characters and of one character) :
  `coef_le_sub_four`, `thm431_three_characters`, `hull_case_one_int`,
  `thm431_one_character`; its hypotheses for `F_2^m` : `piChar_zero`, `pi_card_four`.
* Theorem 4.31 (no character) : `triple_bound_int`, `walsh_step1_int`,
  `thm431_small_coefficient`, `sign_product_parity`, `defect_as_indicator`,
  `three_defects_T`, `thm431_three_defects`.
* Theorem 4.31 (no character, characters not all equal, `q ≥ 8`) :
  `walsh_last_character`, `defect_coef`, `coef_bound_eq`, `coef_bound_ne`,
  `thm431_three_defects_mixed`.
* Theorem 4.31 (assembled lower bound `d(Hull) ≥ 2q` for `q ≥ 8`) : `walsh_type`,
  `T_swap12`, `T_swap23`, `thm431_lower_bound`.
* Theorem 4.31 for `F_2^m`, `m ≥ 3`, without hypotheses : `dyadic_hull_lower_bound`;
* Theorem 4.31 (the bound `2q` is attained) : `two_ind_zero_or_one`, `two_rows_T`.
* Lemma 4.29 in one statement : `lemma429`;
* Proposition 4.30 / Remark 4.39 for any Latin square : `three_lines_weight`,
  `two_rows_weight`.
* Theorem 4.15 (completed: `d(C_L) ≥ 4`, weight `4` means intercalate) :
  `four_le_card`, `sum_four`, `codeword_weight_ge_four`, `weight_four_intercalate`.
* Theorem 4.15 (forward direction in check form) : `sum_two_ind`, `intercalate_codeword`;
* Theorem 3.2 (`d(C_RC) = 4`) : `rectangle_codeword_rc`.
* Theorem 4.31 (words of weight `2q`, first step, `q ≥ 16`) : `walsh_step3_gen`,
  `step3_gen_int`, `thm431_equality_character`.
* Theorem 4.31 (v5 of the paper: the words of weight `2q` are sums of two parallel
  lines, `q ≥ 16`) : `pm_sum_two_defects`, `thm431_equality`.
* Theorem 4.31 (v5: the words of minimum weight, assembled, `q ≥ 16`, and for
  `F_2^m`, `m ≥ 4`, without hypotheses) : `three_characters_values`,
  `thm431_classification`, `dyadic_hull_min_words`.
* Theorem 4.31 for `q = 4` (`d(Hull(C_RCD(2))) ≥ 6`, without computation) :
  `char_of_even_four`, `odd_count_defect_four`, `thm431_order_four`,
  `dyadic_hull_order_four`.
* Theorem 4.31 for `q = 8` (the words of weight `16`, without computation) :
  `walsh_parseval_pm`, `table_card`, `walsh_coef_sum`, `small_equality_termwise`,
  `equality_point`, `two_diagonals_of_characters`, `thm431_small_char`,
  `thm431_small_defect_eight`, `three_small_point`, `sign_prod_neg`,
  `thm431_three_small_eight`, `thm431_small_eight`,
  `thm431_classification_eight`, `iching_hull_min_words`;
* Theorem 4.31 (the words of minimum weight) for all `m ≥ 3` :
  `dyadic_hull_min_words_all`.
* Theorem 4.31 (converse, and the equivalence "weight `2q` iff sum of two parallel
  lines" for `m ≥ 3`) : `sum_two_marked`, `two_diagonals_T`, `two_columns_T`,
  `two_rows_T'`, `two_lines_T`, `dyadic_hull_min_words_iff`.
* Theorem 4.31 (the number `3 · C(q, 2)` of words of minimum weight) : `LineClass`,
  `lineCoord`, `twoLines`, `lineCoord_pair`, `lineCoord_surjective`,
  `twoLines_injective`, `twoLines_index_injective`, `twoLines_index_card`,
  `min_word_as_twoLines`.
* Theorems 3.11 and 4.27 (`dim Hull = rank - 2` for even `q`: the hull is the kernel
  of the parity map, which is well defined and onto) : `hull_parity_well_defined`,
  `hull_iff_parity_zero`, `hull_parity_surjective`, `rc_hull_criterion`,
  `rc_parity_well_defined`, `rc_parity_surjective`.
* Theorem 4.27 as an equality of dimensions (`dim C_L^⊥ = dim Hull(C_L) + 2`) :
  `finrank_range_of_onto`, `wordMap`, `parityMap`, `hull_finrank`.
* Theorem 3.11 for `C_RC` (`dim C_RC^⊥ = 2q - 1`, `dim Hull(C_RC) = 2q - 3`) :
  `rcWordMap`, `rcParityMap`, `rc_ker_finrank`, `rc_range_finrank`,
  `rc_hull_finrank`, `rc_hull_dim`.
* Lemma 3.4, Theorems 3.6 and 3.11 for `C_RCD(m)` (`dim C_RCD(m)^⊥ = 3q - m - 2`,
  `dim Hull(C_RCD(m)) = 3q - m - 4`) : `depMap`, `depMap_injective`, `depMap_range`,
  `rcd_ker_finrank`, `rcd_range_finrank`, `rcd_hull_dim`.
* Theorem 4.34, Step 1 and Theorem 4.33 (i) (`Hull_2 = ⟨H_2, 1_R + 1_C + 1_T⟩`,
  `H_2 ⊆ Hull_2`, `dim Hull_2 ≤ dim H_2 + 1`) : `even_as_pairs`, `sumMap`,
  `w0Triple`, `ker_parity_eq_sup`, `hull_eq_H2_sup`, `H2_le_hull`,
  `hull_finrank_le`, `w0_mem_H2_iff`.
* Theorem 4.34 (`dim Hull_2 = dim H_2 + 1` unless the adjoined word is in `H_2`; the
  case `q ≡ 0 (mod 4)` unconditionally) : `finrank_sup_span_singleton`,
  `hull_finrank_of_not_mem`, `hull_eq_H2_of_mem`, `sgn2`, `sgn2_dep`, `sgn2_eq`,
  `bit_cast`, `sgn2_sum_odd`, `no_odd_dep_int`, `no_odd_dependency`,
  `hull_finrank_H2_mod_four`.
* Theorem 4.34 for `q ≡ 2 (mod 4)` (`Hull_2 = H_2` iff a non-constant dependency
  exists) : `sgn2_pm`, `sgn2_ne`, `nonconstant_dep_sums`, `sum_one_of_sgn2_zero`,
  `w0_mem_H2_iff_nonconstant`, `hull_eq_H2_mod_four_two`,
  `hull_finrank_H2_mod_four_two`.
* Theorem 4.34 in terms of `h(L)` (loops of order `q ≡ 2 (mod 4)`) :
  `nonconstant_dep_iff_hom`, `thm434_hom`, `thm434_no_hom`.
* Theorem 4.31 for the subspace `Hull(C_RCD(m))` (`d ≥ 2q`, `m ≥ 3`) : `sgn2_mul3`,
  `bit_sum_parity`, `weight_zero`, `rcd_hull_weight`, `rcd_hull_min_distance`.
* Theorems 3.6 and 4.31 for subspaces (`d(C_RCD^⊥) ≥ q`; the bound `2q` is attained) :
  `weight_eq_card`, `rcd_dual_min_distance`, `two_rows_mem_hull`, `two_rows_weight'`.
* Lemma 2.5 for the net of a Latin square (`C_L = ⟨lines⟩^⊥`) : `code_iff_orth_lines`.
* Theorem 4.24 for the subspace `C_RCD(m)^⊥` (words of weight `q` are lines) :
  `sgn2_neg_one`, `sgn2_pos_one`, `sum_one_marked`, `diag_sign_sum`, `col_sign_sum`,
  `row_sign_sum`, `rcd_dual_weight_q`.
* Theorem 4.31 for the subspace `Hull(C_RCD(m))` (words of weight `2q` are sums of two
  parallel lines) : `rcd_hull_weight_2q`.
* Theorem 3.2 for the subspace `C_RC^⊥` (`d ≥ q`; the words of weight `q` are the rows
  and columns, `q ≥ 3`) : `bit2`, `mul_q_cases`, `rc_weight_cases`, `count_one_point`,
  `bit2_sum_bounds`, `all_zero_of_sum`, `compl_sum`, `all_one_of_sum`,
  `point_of_sum_one`, `copoint_of_sum`, `rc_weight_formula`, `rc_dual_core`,
  `rc_dual_min_distance`, `rc_dual_weight_q`.
* The dimension of `C_L` itself (`dim C_L + dim C_L^⊥ = q²`; Theorem 3.6,
  `dim C_RCD(m) = q² - 3q + m + 2`) : `rank_nullity_transpose`, `lineMatrix`,
  `lineMatrix_mulVec`, `lineMatrix_range`, `row_check_sum`, `col_check_sum`,
  `sym_check_sum`, `mem_ker_lineMatrix_iff`, `code_finrank`, `rcd_code_finrank`.
* Theorem 3.2 (`dim C_RC = (q - 1)²`) : `rcLineMatrix`, `rcLineMatrix_mulVec`,
  `rcLineMatrix_range`, `mem_ker_rcLineMatrix_iff`, `rc_code_finrank_add`,
  `rc_code_finrank`.
* The lines and the sums of two parallel lines as words (weights `q` and `2q`, membership
  in the hull) : `bit_ind`, `bit_ind_two`, `row_int_sum`,
  `col_int_sum`, `sym_int_sum`, `row_word_weight`, `col_word_weight`,
  `sym_word_weight`, `two_cols_weight`, `two_syms_weight`, `two_cols_mem_hull`,
  `two_syms_mem_hull`.
* Theorem 4.15 for the subspace `C_L` (`d ≥ 4`; weight `4` means intercalate) :
  `code_min_distance`, `code_weight_four`, `intercalateWord`, `intercalate_mem_code`.
* Theorem 4.15 completed (the words of weight `4` of `C_L` are the indicator functions
  of the intercalates) : `rectangle_intercalate`, `support_four`, `pair_ind`,
  `bit_ind_mul`, `rectangle_word_eq`, `intercalateWord_weight`, `code_weight_four_eq`.
* Theorem 4.23 for subspaces (`Hull(C_{L*})` has a word of weight `4`) :
  `lstar_word_point`, `lstar_word_weight`, `lstar_word_mem_hull`.
* Theorem 4.24 (exactly `3q` words of minimum weight in `C_RCD(m)^⊥`) : `lineWord`,
  `lineWord_weight`, `lineWord_mem_range`, `lineWord_injective`,
  `rcd_dual_min_words`, `rcd_dual_min_words_card`.
* Theorem 4.31 (exactly `3 · C(q, 2)` words of minimum weight in `Hull(C_RCD(m))`) :
  `twoLineWord`, `twoLineWord_pair`, `twoLineWord_row_eq`, `twoLineWord_col_eq`,
  `twoLineWord_diag_eq`, `twoLineWord_mem_hull`, `twoLineWord_weight`,
  `twoLineWord_index_injective`, `rcd_hull_min_words`, `rcd_hull_min_words_card`.
* Theorem 3.2 (exactly `2q` words of minimum weight in `C_RC^⊥`) : `rcLineWord`,
  `rcLineWord_weight`, `rcLineWord_mem_range`, `rcLineWord_injective`,
  `rc_dual_min_words`, `rc_dual_min_words_card`.
* Proposition 3.9 (the natural symmetries preserve `C_RCD^⊥` and its hull) :
  `translate_word`, `aut_word`, `swap_word`, `shear_word`, `translate_mem_range`,
  `aut_mem_range`, `swap_mem_range`, `shear_mem_range`, `translate_mem_hull`,
  `aut_mem_hull`, `swap_mem_hull`, `shear_mem_hull`.
* Proposition 3.9 (the natural symmetries preserve `C_RCD`) : `orth_comp_equiv`,
  `translateEquiv`, `autEquiv`, `swapEquiv`, `shearEquiv`, `translate_mem_code`,
  `aut_mem_code`, `swap_mem_code`, `shear_mem_code`.
* Theorem 3.8 (the form of the automorphisms of `C_RC^⊥`) : `weight_comp_equiv`,
  `rcLineWord_inl_one`, `rcLineWord_inr_one`, `fibre_row_col_absurd`,
  `coord_dichotomy`, `rc_aut_form`.
* Theorem 3.8 completed (`Aut(C_RC^⊥)` and its order `2 (q!)²`) : `rc_prod_mem_range`,
  `rc_prod_swap_mem_range`, `prod_map_bijective`, `prod_swap_bijective`,
  `rc_aut_equiv`, `rcAut`, `rc_aut_set`, `rcAut_injective`, `rc_aut_card`.
* Theorem 3.10, first step (an automorphism of `C_RCD(m)^⊥` permutes the parallel
  classes) : `fibre_lines_absurd`, `coord_trichotomy`, `lineWord_one`,
  `lineCoord_pair_inj`, `line_two_points`, `rcd_aut_classes_two_le`.
* Theorem 3.10, second step (class-preserving automorphisms are
  `(u, v) ↦ (T u + a, T v + b)`) : `autotopism_affine`, `class_preserving_form`.
* Theorem 3.10 and Corollary 4.26 (every automorphism of `C_RCD(m)^⊥`, `m ≥ 2`, lies in
  `G² ⋊ (GL(m, 2) × S_3)`) : `lineCoord_third`, `classMap_bijective`, `classEquiv`,
  `aut_reduce`, `rcd_aut_form_two_le`.
* Proposition 3.9 and Theorem 3.10 as one statement (a permutation preserves `C_RCD(m)^⊥`,
  `m ≥ 2`, iff it is of this form; the form is unique) : `class_word_mem_range`,
  `form_mem_range`, `rcd_aut_iff_two_le`, `aut_form_unique`.
* Theorem 3.10 and Corollary 4.26 (`|Aut(C_RCD(m)^⊥)| = 6 q² |GL(m, 2)|`, `m ≥ 2`) :
  `lineClass_card`, `lineClass_third`, `exists_perm_rowcol`, `rcdAut`, `rcdAut_apply`,
  `rcdAut_injective`, `rcd_aut_set_two_le`, `rcd_aut_card_two_le`.
* Lemma 2.1 (`rank (M Mᵀ) = k - dim Hull`) : `gram_rank_hull`, `gram_rank_hull'`.
* Proposition 2.6 (axiom (iv) of the net is the Latin property) : `latin_iff_net`,
  `net_row_col`, `net_row_sym`, `net_col_sym`.
* The automorphisms form a group; `Aut(C_RCD(m)^⊥)` as a subgroup of order
  `6 q² |GL(m, 2)|` : `compMap`, `compMap_injective`, `preserve_symm`, `autSubgroup`,
  `mem_autSubgroup`, `rcd_autSubgroup_eq_two_le`, `rcd_autSubgroup_card_two_le`.
* `Aut(C_L) = Aut(C_L^⊥)` for every Latin square (`(C^⊥)^⊥ = C` in matrix form) :
  `mem_range_of_orth_ker`, `range_iff_orth_code`, `code_of_dual_preserved`,
  `dual_of_code_preserved`, `autSubgroup_code_eq`, `rcd_code_autSubgroup_card_two_le`.
* `Aut(C) = Aut(C^⊥)` for every code `C = ker Mᵀ`; Theorem 3.8 for the group
  (`|Aut(C_RC)| = |Aut(C_RC^⊥)| = 2 (q!)²`) : `orth_comp_perm`, `ker_transpose_iff_orth`,
  `autSubgroup_ker_eq_range`, `rc_autSubgroup_eq`, `rc_autSubgroup_card`,
  `rc_autSubgroup_code_eq`, `rc_code_autSubgroup_card`.
* Moorhouse's rank formula for `p = 2` without assumption (`rank_2 N_3(L) = 3q - 2 - h(L)`),
  Corollary 4.5 and Theorem 4.27 without assumption : `loopHom`, `mem_loopHom`,
  `loopDepMap`, `loopDepMap_injective`, `loopDepMap_range`, `loop_ker_finrank`,
  `moorhouse_rank_two`, `loop_code_dim`, `loop_hull_dim`.
* Moorhouse's bound for `p = 2` without assumption (`2^{h(L)}` divides `q`) and the
  inequality of Corollary 4.6 : `hom_family_surjective`, `hom_family_card`,
  `loopHom_pow_dvd`, `loopHom_le`, `loop_code_dim_le`.
* Moorhouse's theorem for `p = 2`, the case of equality, and Corollary 4.6 complete
  (`dim C_L = q² - 3q + 2 + m` iff the loop is isomorphic to `F_2^m`) : `loopHom_family`,
  `hom_family_bijective`, `loop_iso_of_hom_dim`, `loopHom_finrank_of_iso`,
  `cor46_equality`.
* Isotopy invariance of the net code; Corollary 4.6 for every Latin square of order `2^m`
  (`dim C_L ≤ q² - 3q + 2 + m`, equality iff isotopic to `F_2^m`) : `pullMap`,
  `pullMap_injective`, `isotopy_range_eq`, `isotopy_range_finrank`, `isotopy_code_finrank`,
  `exists_loop_isotope`, `latin_code_dim_le`, `latin_cor46`.
* Proposition 4.17, the case of equality in terms of isotopy (`I(L)` maximal iff `L` is
  isotopic to the addition table of `F_2^m`) : `every_triple_isotope`,
  `intercalate_property_of_isotopy`, `elementary_abelian_iso`, `prop417_isotopic`,
  `prop417_iff`, `prop417_card_isotopic`.
* Proposition 4.17 with the number of intercalates, both directions; Corollary 4.16;
  Theorem 4.15 as one statement : `card_of_every_triple`, `prop417_card_iff`,
  `dyadic_intercalates_card`, `weight_four_iff`.
* Theorem 4.15 (`A_4(C_L) = I(L)`) and Corollary 4.16 (`A_4(C_RCD) = q²(q - 1)/4`) :
  `intercalateWord_ne_zero_iff`, `intercalateWord_swap_rows`, `intercalateWord_swap_cols`,
  `intercalateWord_support_card`, `intercalate_fibre_card`, `weight_four_card`,
  `dyadic_weight_four_card`.
* Theorem 4.34 in terms of `h(L)` and the dimension of `H_2` : `loopHom_finrank_le_one`,
  `thm434_mod_four_two`, `H2_dim_mod_four`, `H2_dim_mod_four_two`, `codim_H2_mod_four`,
  `codim_H2_mod_four_two`.
* `H_2` is an isotopy invariant; `dim H_2 = 3q - 5` and Theorem 4.34 for every Latin square
  of order `q ≡ 2 (mod 4)` : `isotopy_H2_eq`, `isotopy_H2_finrank`,
  `latin_H2_dim_mod_four_two`, `latin_hull_eq_H2_iff`.
* Proposition 2.6, the converse construction (a labelled `3`-net is the net of a unique
  Latin square) : `latin_of_net`, `latin_of_net_unique`.
* Theorem 3.8 as an isomorphism of groups (`Aut(C_RC) ≅ S_q ≀ S_2`) : `Wr`, `Wr.instGroup`,
  `Wr.false_mul`, `Wr.true_mul`, `rcHom`, `rcHom_apply`, `rcHom_injective`, `rcHom_range`,
  `rcMulEquiv`, `rcMulEquiv_apply`, `rcCodeMulEquiv`.
* Theorem 4.24 for `m = 2` (the words of weight `4` of `C_RCD(2)^⊥` are the lines), hence
  for all `m ≥ 2` : `rcd_hull_weight_two`, `row_word_weight_four`, `rcd_dual_weight_four`,
  `rcd_dual_weight_q_two_le`.
* Theorem 4.24 and Corollary 4.26 for all `m ≥ 2` : `rcd_dual_min_words_two_le`,
  `rcd_dual_min_words_card_two_le`, `rcd_aut_classes_two_le`, `rcd_aut_form_two_le`,
  `rcd_aut_iff_two_le`, `rcd_aut_set_two_le`, `rcd_aut_card_two_le`,
  `rcd_autSubgroup_eq_two_le`, `rcd_autSubgroup_card_two_le`,
  `rcd_code_autSubgroup_card_two_le`.
* Corollary 4.26 as an isomorphism of groups (`Aut(C_RCD(m)) ≅ G² ⋊ (GL(m, 2) × S_3)`,
  `m ≥ 2`) : `lineCoord_affine`, `RcdGrp`, `RcdGrp.instGroup`, `RcdGrp.mul_def`, `rcdHom`,
  `rcdHom_apply`, `rcdHom_injective`, `rcdHom_range`, `rcdMulEquiv`, `rcdMulEquiv_apply`,
  `rcdCodeMulEquiv`.
* `|GL(m, 2)| = ∏ (2^m - 2^i)`, the order formula of Corollary 4.26 and the parameters of
  the I-Ching table (`m = 3`) : `addEquivLinearEquiv`, `addAut_card`, `rcd_aut_order`,
  `iching_pi_card`, `iching_code_dim`, `iching_dual_dim`, `iching_hull_dim`,
  `iching_dual_min_words_card`, `iching_hull_min_words_card`, `iching_weight_four_card`,
  `iching_aut_order`, `iching_rc_aut_order`.
* Single statements for Theorem 3.2 (`d(C_RC) = 4`), Lemma 4.21, Theorem 4.15 (`d ≥ 6` without
  intercalates), Theorem 4.23 (`d(C_{L*}^⊥) = 4`), Proposition 4.30 and Theorem 4.31 for
  `m = 2` : `rc_code_min_distance`, `rc_code_weight_four`, `weight_ge_of_rows`,
  `dual_light_mem_hull`, `hull_le_dual`, `hull_le_code`, `dual_light_mem_code`,
  `dual_min_distance_ge_four`, `code_weight_even`, `code_weight_four_iff_intercalate`,
  `code_weight_ge_six`, `lstar_dual_min_distance`, `three_lines_mem_hull`,
  `three_lines_word_weight`, `rcd_hull_two_min_distance`.

Vectors over a field of characteristic 2 are functions into a commutative ring
`K` together with the hypothesis `h2 : (2 : K) = 0`; take `K = ZMod 2` and
`h2 = two_eq_zero_zmod2` for the binary case.
-/

open scoped BigOperators

namespace IChingGeneral

variable {G K : Type*} [AddCommGroup G] [CommRing K]

/-- In `ZMod 2` we have `2 = 0`.  (If `decide` fails in your Mathlib version,
replace the proof by `CharTwo.two_eq_zero`.) -/
theorem two_eq_zero_zmod2 : (2 : ZMod 2) = 0 := by decide

/-! ## Proposition 2.9: the dyadic table is a Latin square -/

/-- Every row of the table `(u,v) ↦ u + v` is a bijection. -/
theorem dyadic_row_bijective (u : G) : Function.Bijective (fun v : G => u + v) :=
  (Equiv.addLeft u).bijective

/-- Every column of the table `(u,v) ↦ u + v` is a bijection. -/
theorem dyadic_col_bijective (v : G) : Function.Bijective (fun u : G => u + v) :=
  (Equiv.addRight v).bijective

/-! ## Theorem 3.6 / Corollary 4.16: intercalates of the dyadic table -/

/-- In an elementary abelian 2-group, the cells `(u,v)` and `(u+a,v+a)` carry
the same symbol, and so do `(u,v+a)` and `(u+a,v)`: for `a ≠ 0` these four
cells form an intercalate. -/
theorem dyadic_intercalate (hG : ∀ x : G, x + x = 0) (u v a : G) :
    u + v = (u + a) + (v + a) ∧ u + (v + a) = (u + a) + v := by
  constructor
  · rw [show u + a + (v + a) = u + v + (a + a) by abel, hG a, add_zero]
  · abel

/-! ## Proposition 3.9: translations permute the dyadic diagonals -/

/-- The translation `(u,v) ↦ (u+a, v+b)` maps the diagonal `D_t` to `D_{t+a+b}`. -/
theorem translation_diagonal (u v a b : G) :
    (u + a) + (v + b) = (u + v) + (a + b) := by
  abel

/-! ## Lemma 3.4: dependencies among the row, column and dyadic checks -/

/-- A dependency `A(u) + B(v) + C(u+v) = 0` forces `D = C + C(0)` to be
additive and `(A,B,C) = (D + A(0), D + B(0), D + A(0) + B(0))`. -/
theorem dep_forward (h2 : (2 : K) = 0) (A B C : G → K)
    (h : ∀ u v, A u + B v + C (u + v) = 0) :
    (∀ u v, C (u + v) = C u + C v + C 0) ∧
    (∀ u, A u = C u + C 0 + A 0) ∧
    (∀ v, B v = C v + C 0 + B 0) ∧
    C 0 = A 0 + B 0 := by
  have h00 : A 0 + B 0 + C 0 = 0 := by
    have := h 0 0
    rwa [add_zero] at this
  have hA : ∀ u, A u + B 0 + C u = 0 := by
    intro u
    have := h u 0
    rwa [add_zero] at this
  have hB : ∀ v, A 0 + B v + C v = 0 := by
    intro v
    have := h 0 v
    rwa [zero_add] at this
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro u v
    linear_combination h u v + hA u + hB v + h00
      - (A u + B v + A 0 + B 0 + C u + C v + C 0) * h2
  · intro u
    linear_combination hA u + h00 - (B 0 + C u + A 0 + C 0) * h2
  · intro v
    linear_combination hB v + h00 - (A 0 + C v + B 0 + C 0) * h2
  · linear_combination h00 - (A 0 + B 0) * h2

/-- Conversely every triple `(D + α, D + β, D + α + β)` with `D` additive is a
dependency. -/
theorem dep_backward (h2 : (2 : K) = 0) (D : G → K)
    (hD : ∀ u v, D (u + v) = D u + D v) (α β : K) (u v : G) :
    (D u + α) + (D v + β) + (D (u + v) + α + β) = 0 := by
  rw [hD u v]
  linear_combination (D u + D v + α + β) * h2

/-! ## Lemma 3.5: the four-cell identity -/

/-- For `F(u,v) = A(u) + B(v) + C(u+v)` in characteristic 2 on an elementary
abelian 2-group,
`F(u,v) + F(u+a,v) + F(u,v+a) + F(u+a,v+a) = 0`.
Hence if `F(u,v) ≠ 0`, one of the other three values is nonzero, for every `a`. -/
theorem four_cell_sum (h2 : (2 : K) = 0) (hG : ∀ x : G, x + x = 0)
    (A B C : G → K) (u v a : G) :
    (A u + B v + C (u + v)) + (A (u + a) + B v + C ((u + a) + v))
      + (A u + B (v + a) + C (u + (v + a)))
      + (A (u + a) + B (v + a) + C ((u + a) + (v + a))) = 0 := by
  have e1 : (u + a) + (v + a) = u + v := by
    rw [show u + a + (v + a) = u + v + (a + a) by abel, hG a, add_zero]
  have e2 : u + (v + a) = (u + a) + v := by abel
  rw [e1, e2]
  linear_combination
    (A u + B v + C (u + v) + A (u + a) + B (v + a) + C (u + a + v)) * h2

/-! ## Lemma 3.5, completed: every nonzero dual word has weight at least `q` -/

/-- **Lemma 3.5.**  Let `F(u,v) = A(u) + B(v) + C(u+v)` on an elementary abelian
2-group `G`, in characteristic 2.  If `F` is nonzero at some cell `(u0,v0)`,
then its support has at least `q = |G|` elements.

Proof: for every `a` the support contains a cell `p` with `g p = a`, where
`g (u,v) = v + v0` if `u = u0` and `g (u,v) = u + u0` otherwise; for `a = 0`
this is `(u0,v0)`, and for `a ≠ 0` it is one of `(u0+a,v0)`, `(u0,v0+a)`,
`(u0+a,v0+a)` by the four-cell identity.  So `g` maps the support onto `G`. -/
theorem card_le_support [Fintype G] [DecidableEq K]
    (h2 : (2 : K) = 0) (hG : ∀ x : G, x + x = 0) (A B C : G → K) (u0 v0 : G)
    (h0 : A u0 + B v0 + C (u0 + v0) ≠ 0) :
    Fintype.card G ≤
      (Finset.univ.filter
        (fun p : G × G => A p.1 + B p.2 + C (p.1 + p.2) ≠ 0)).card := by
  classical
  have key : ∀ x a : G, x + a + x = a := by
    intro x a
    rw [add_right_comm, hG x, zero_add]
  have hsub : (Finset.univ : Finset G) ⊆
      (Finset.univ.filter
        (fun p : G × G => A p.1 + B p.2 + C (p.1 + p.2) ≠ 0)).image
        (fun p : G × G => if p.1 = u0 then p.2 + v0 else p.1 + u0) := by
    intro a _
    rw [Finset.mem_image]
    by_cases ha : a = 0
    · refine ⟨(u0, v0), Finset.mem_filter.mpr ⟨Finset.mem_univ _, h0⟩, ?_⟩
      change (if u0 = u0 then v0 + v0 else u0 + u0) = a
      rw [ite_eq_left rfl, hG v0, ha]
    · have hne : ¬ (u0 + a = u0) := fun h =>
        ha (add_left_cancel (h.trans (add_zero u0).symm))
      by_cases h1 : A (u0 + a) + B v0 + C (u0 + a + v0) = 0
      · by_cases h3 : A u0 + B (v0 + a) + C (u0 + (v0 + a)) = 0
        · have h4 : A (u0 + a) + B (v0 + a) + C (u0 + a + (v0 + a)) ≠ 0 := by
            intro h4
            apply h0
            have hs := four_cell_sum h2 hG A B C u0 v0 a
            linear_combination hs - h1 - h3 - h4
          refine ⟨(u0 + a, v0 + a),
            Finset.mem_filter.mpr ⟨Finset.mem_univ _, h4⟩, ?_⟩
          change (if u0 + a = u0 then v0 + a + v0 else u0 + a + u0) = a
          rw [ite_eq_right hne, key]
        · refine ⟨(u0, v0 + a),
            Finset.mem_filter.mpr ⟨Finset.mem_univ _, h3⟩, ?_⟩
          change (if u0 = u0 then v0 + a + v0 else u0 + u0) = a
          rw [ite_eq_left rfl, key]
      · refine ⟨(u0 + a, v0),
          Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1⟩, ?_⟩
        change (if u0 + a = u0 then v0 + v0 else u0 + a + u0) = a
        rw [ite_eq_right hne, key]
  calc Fintype.card G = (Finset.univ : Finset G).card := Finset.card_univ.symm
    _ ≤ _ := Finset.card_le_card hsub
    _ ≤ _ := Finset.card_image_le

/-- Lemma 3.5 over `F_2`: every nonzero word of `C_RCD(m)^⊥` has weight at
least `q`, that is, `d(C_RCD(m)^⊥) ≥ q` (Theorem 3.6). -/
theorem card_le_support_binary [Fintype G]
    (hG : ∀ x : G, x + x = 0) (A B C : G → ZMod 2) (u0 v0 : G)
    (h0 : A u0 + B v0 + C (u0 + v0) ≠ 0) :
    Fintype.card G ≤
      (Finset.univ.filter
        (fun p : G × G => A p.1 + B p.2 + C (p.1 + p.2) ≠ 0)).card :=
  card_le_support two_eq_zero_zmod2 hG A B C u0 v0 h0

/-! ## Lemmas 4.21 and 4.29: the sum of a dual codeword along a row -/

omit [AddCommGroup G] in
/-- For a Latin square `L` (only bijectivity of the rows is used) and
`F(u,v) = A(u) + B(v) + C(L(u,v))`, the sum of `F` along the row `u` is
`q • A(u) + ∑ B + ∑ C`. -/
theorem row_sum [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (A B C : G → K) (u : G) :
    ∑ v, (A u + B v + C (L u v))
      = Fintype.card G • A u + ∑ v, B v + ∑ t, C t := by
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ, (hrow u).sum_comp C]

omit [AddCommGroup G] in
/-- If `q` is even and the characteristic is 2, the sum along a row does not
depend on the row: it equals `∑ B + ∑ C`.  This is the key step of
Lemma 4.21 and of the hull criterion of Lemma 4.29. -/
theorem row_sum_even [Fintype G] (h2 : (2 : K) = 0) (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (A B C : G → K) (u : G)
    (k : ℕ) (hk : Fintype.card G = 2 * k) :
    ∑ v, (A u + B v + C (L u v)) = ∑ v, B v + ∑ t, C t := by
  rw [row_sum L hrow A B C u, hk, nsmul_eq_mul]
  push_cast
  linear_combination (k : K) * A u * h2

/-- The same for the dyadic table. -/
theorem dyadic_row_sum_even [Fintype G] (h2 : (2 : K) = 0) (A B C : G → K)
    (u : G) (k : ℕ) (hk : Fintype.card G = 2 * k) :
    ∑ v, (A u + B v + C (u + v)) = ∑ v, B v + ∑ t, C t :=
  row_sum_even h2 (fun u v => u + v) dyadic_row_bijective A B C u k hk

/-! ## Theorem 4.34, Step 2: normalised dependencies are loop homomorphisms -/

omit [AddCommGroup G] in
/-- Let `L` be a Latin square normalised so that `e` is a two-sided identity,
and let `(α, β, γ)` be a dependency among its lines with `α(e) = β(e) = 0`.
Then `α = β = γ`, and `γ` is a homomorphism of the loop `(G, L)` to `(K, +)`. -/
theorem normalized_dep (h2 : (2 : K) = 0) (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) (α β γ : G → K)
    (h : ∀ u v, α u + β v + γ (L u v) = 0) (hα : α e = 0) (hβ : β e = 0) :
    (∀ u, α u = γ u) ∧ (∀ v, β v = γ v) ∧
    ∀ u v, γ (L u v) = γ u + γ v := by
  have h1 : ∀ u, α u + γ u = 0 := by
    intro u
    have := h u e
    rwa [hLe u, hβ, add_zero] at this
  have h3 : ∀ v, β v + γ v = 0 := by
    intro v
    have := h e v
    rwa [heL v, hα, zero_add] at this
  have ha : ∀ u, α u = γ u := by
    intro u
    linear_combination h1 u - γ u * h2
  have hb : ∀ v, β v = γ v := by
    intro v
    linear_combination h3 v - γ v * h2
  refine ⟨ha, hb, ?_⟩
  intro u v
  linear_combination h u v - ha u - hb v - (γ u + γ v) * h2

/-! ## Lemma 4.29: the sum of a dual codeword along a column -/

omit [AddCommGroup G] in
/-- The sum of `F(u,v) = A(u) + B(v) + C(L(u,v))` along the column `v` is
`∑ A + q • B(v) + ∑ C`. -/
theorem col_sum [Fintype G] (L : G → G → G)
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K) (v : G) :
    ∑ u, (A u + B v + C (L u v))
      = ∑ u, A u + Fintype.card G • B v + ∑ t, C t := by
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const,
    Finset.card_univ,
    show ∑ u, C (L u v) = ∑ t, C t from (hcol v).sum_comp C]

omit [AddCommGroup G] in
/-- If `q` is even and the characteristic is 2, the sum along a column is
`∑ A + ∑ C`, independently of the column. -/
theorem col_sum_even [Fintype G] (h2 : (2 : K) = 0) (L : G → G → G)
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K) (v : G)
    (k : ℕ) (hk : Fintype.card G = 2 * k) :
    ∑ u, (A u + B v + C (L u v)) = ∑ u, A u + ∑ t, C t := by
  rw [col_sum L hcol A B C v, hk, nsmul_eq_mul]
  push_cast
  linear_combination (k : K) * B v * h2

/-! ## Theorem 4.15 (one direction): an intercalate is a codeword of `C_L` -/

omit [AddCommGroup G] in
/-- Let `L` be any Latin square and let rows `u, u'` and columns `v, v'` form
an intercalate: `L u v = L u' v'` and `L u v' = L u' v`.  Then every word
`F(u,v) = A(u) + B(v) + C(L(u,v))` of `C_L^⊥` sums to zero over the four cells.
In other words the intercalate is orthogonal to `C_L^⊥`, i.e. it is a codeword
of `C_L` (of weight 4). -/
theorem intercalate_orthogonal (h2 : (2 : K) = 0) (L : G → G → G)
    (A B C : G → K) (u u' v v' : G)
    (e1 : L u v = L u' v') (e2 : L u v' = L u' v) :
    (A u + B v + C (L u v)) + (A u + B v' + C (L u v'))
      + (A u' + B v + C (L u' v)) + (A u' + B v' + C (L u' v')) = 0 := by
  rw [e1, e2]
  linear_combination
    (A u + A u' + B v + B v' + C (L u' v') + C (L u' v)) * h2

/-! ## Lemma 4.20: the weight formula

The coefficient functions `A, B, C : G → F_2` are represented by their
`0/1`-valued integer lifts `α, β, γ : G → ℤ`.  Then `F(u,v) = 1` exactly when
`(α u + β v + γ (L u v)) % 2 = 1`, so the weight of `F` is the double sum of
these residues. -/

/-- For `x, y, z ∈ {0,1}`: `(x+y+z) mod 2 = x+y+z - 2(xy+yz+xz) + 4xyz`.
(If `norm_num` fails in your Mathlib version, replace it by `decide`.) -/
theorem parity_identity (x y z : ℤ) (hx : x = 0 ∨ x = 1) (hy : y = 0 ∨ y = 1)
    (hz : z = 0 ∨ z = 1) :
    (x + y + z) % 2 = x + y + z - 2 * (x * y + y * z + x * z) + 4 * (x * y * z) := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    rcases hz with rfl | rfl <;> norm_num

omit [AddCommGroup G] in
/-- The counting identity behind Lemma 4.20, for arbitrary integer functions:
with `a = ∑ α`, `b = ∑ β`, `c = ∑ γ` and `z = ∑ α β γ∘L`, the double sum of
`α + β + γ∘L - 2(αβ + β γ∘L + α γ∘L) + 4 α β γ∘L` equals
`q(a+b+c) - 2(ab+bc+ac) + 4z`. -/
theorem weight_formula_sum [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (α β γ : G → ℤ) :
    ∑ u, ∑ v, (α u + β v + γ (L u v)
        - 2 * (α u * β v + β v * γ (L u v) + α u * γ (L u v))
        + 4 * (α u * β v * γ (L u v)))
      = (Fintype.card G : ℤ) * (∑ u, α u + ∑ v, β v + ∑ t, γ t)
        - 2 * ((∑ u, α u) * (∑ v, β v) + (∑ v, β v) * (∑ t, γ t)
            + (∑ u, α u) * (∑ t, γ t))
        + 4 * ∑ u, ∑ v, α u * β v * γ (L u v) := by
  have s1 : ∑ u, ∑ _v : G, α u = (Fintype.card G : ℤ) * ∑ u, α u := by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [Finset.mul_sum]
  have s2 : ∑ _u : G, ∑ v, β v = (Fintype.card G : ℤ) * ∑ v, β v := by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have s3 : ∑ u, ∑ v, γ (L u v) = (Fintype.card G : ℤ) * ∑ t, γ t := by
    have h : ∀ u, ∑ v, γ (L u v) = ∑ t, γ t := fun u => (hrow u).sum_comp γ
    simp only [h, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have s4 : ∑ u, ∑ v, α u * β v = (∑ u, α u) * (∑ v, β v) := by
    rw [Finset.sum_mul]
    simp only [Finset.mul_sum]
  have s5 : ∑ u, ∑ v, β v * γ (L u v) = (∑ v, β v) * (∑ t, γ t) := by
    rw [Finset.sum_comm, Finset.sum_mul]
    have h : ∀ v, ∑ u, γ (L u v) = ∑ t, γ t := fun v => (hcol v).sum_comp γ
    simp only [← Finset.mul_sum, h]
  have s6 : ∑ u, ∑ v, α u * γ (L u v) = (∑ u, α u) * (∑ t, γ t) := by
    rw [Finset.sum_mul]
    have h : ∀ u, ∑ v, γ (L u v) = ∑ t, γ t := fun u => (hrow u).sum_comp γ
    simp only [← Finset.mul_sum, h]
  have t1 : ∑ u, ∑ v, 2 * (α u * β v + β v * γ (L u v) + α u * γ (L u v))
      = 2 * (∑ u, ∑ v, α u * β v + ∑ u, ∑ v, β v * γ (L u v)
          + ∑ u, ∑ v, α u * γ (L u v)) := by
    simp only [Finset.mul_sum, mul_add, Finset.sum_add_distrib]
  have t2 : ∑ u, ∑ v, 4 * (α u * β v * γ (L u v))
      = 4 * ∑ u, ∑ v, α u * β v * γ (L u v) := by
    simp only [Finset.mul_sum]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib]
  rw [t1, t2, s1, s2, s3, s4, s5, s6]
  ring

omit [AddCommGroup G] in
/-- **Lemma 4.20 (weight formula).**  Let `L` be a Latin square of order `q`
and let `α, β, γ` be the `0/1` indicator functions of the sets `A_1, B_1, C_1`,
of sizes `a, b, c`.  The weight of `F(u,v) = A(u) + B(v) + C(L(u,v))` is
`q(a+b+c) - 2(ab+bc+ca) + 4z`, where `z` is the number of cells of
`A_1 × B_1` whose symbol lies in `C_1`. -/
theorem weight_formula [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (α β γ : G → ℤ)
    (hα : ∀ u, α u = 0 ∨ α u = 1) (hβ : ∀ v, β v = 0 ∨ β v = 1)
    (hγ : ∀ t, γ t = 0 ∨ γ t = 1) :
    ∑ u, ∑ v, (α u + β v + γ (L u v)) % 2
      = (Fintype.card G : ℤ) * (∑ u, α u + ∑ v, β v + ∑ t, γ t)
        - 2 * ((∑ u, α u) * (∑ v, β v) + (∑ v, β v) * (∑ t, γ t)
            + (∑ u, α u) * (∑ t, γ t))
        + 4 * ∑ u, ∑ v, α u * β v * γ (L u v) :=
  calc ∑ u, ∑ v, (α u + β v + γ (L u v)) % 2
      = ∑ u, ∑ v, (α u + β v + γ (L u v)
        - 2 * (α u * β v + β v * γ (L u v) + α u * γ (L u v))
        + 4 * (α u * β v * γ (L u v))) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
          parity_identity _ _ _ (hα u) (hβ v) (hγ _)))
    _ = _ := weight_formula_sum L hrow hcol α β γ

/-- The arithmetic of Theorem 4.23: for `q = 2k`, `a = b = c = k` and `z = 1`
the weight formula gives weight `4`, whatever the order `q`. -/
theorem weight_formula_cex (k : ℤ) :
    (2 * k) * (k + k + k) - 2 * (k * k + k * k + k * k) + 4 * 1 = 4 := by
  ring

/-- The arithmetic of Remark 4.39 for `R_u + C_v + T_t` (`a = b = c = 1`):
weight `3q - 6` if the three lines are not concurrent (`z = 0`) and `3q - 2`
if they are (`z = 1`). -/
theorem weight_formula_three_lines (q z : ℤ) :
    q * (1 + 1 + 1) - 2 * (1 * 1 + 1 * 1 + 1 * 1) + 4 * z = 3 * q - 6 + 4 * z := by
  ring

/-! ## Lemma 4.29: the sum of a dual codeword along a symbol class -/

omit [AddCommGroup G] in
/-- A weighted version of the symbol-class sum: for any weight `δ` on the
symbols, `∑_{u,v} δ(L(u,v)) F(u,v) = (∑A)(∑δ) + (∑B)(∑δ) + q ∑ C δ`. -/
theorem symbol_sum_general [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C δ : G → K) :
    ∑ u, ∑ v, (A u * δ (L u v) + B v * δ (L u v) + C (L u v) * δ (L u v))
      = (∑ u, A u) * (∑ s, δ s) + (∑ v, B v) * (∑ s, δ s)
        + (Fintype.card G : K) * ∑ s, C s * δ s := by
  have p1 : ∑ u, ∑ v, A u * δ (L u v) = (∑ u, A u) * (∑ s, δ s) := by
    rw [Finset.sum_mul]
    have h : ∀ u, ∑ v, δ (L u v) = ∑ s, δ s := fun u => (hrow u).sum_comp δ
    simp only [← Finset.mul_sum, h]
  have p2 : ∑ u, ∑ v, B v * δ (L u v) = (∑ v, B v) * (∑ s, δ s) := by
    rw [Finset.sum_comm, Finset.sum_mul]
    have h : ∀ v, ∑ u, δ (L u v) = ∑ s, δ s := fun v => (hcol v).sum_comp δ
    simp only [← Finset.mul_sum, h]
  have p3 : ∑ u, ∑ v, C (L u v) * δ (L u v)
      = (Fintype.card G : K) * ∑ s, C s * δ s := by
    have h : ∀ u, ∑ v, C (L u v) * δ (L u v) = ∑ s, C s * δ s :=
      fun u => (hrow u).sum_comp (fun s => C s * δ s)
    simp only [h, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  simp only [Finset.sum_add_distrib]
  rw [p1, p2, p3]

omit [AddCommGroup G] in
/-- The sum of `F(u,v) = A(u) + B(v) + C(L(u,v))` over the symbol class `T_t`
is `∑ A + ∑ B + q • C(t)`. -/
theorem symbol_sum [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K) (t : G) :
    ∑ u, ∑ v, (A u * (if L u v = t then 1 else 0) + B v * (if L u v = t then 1 else 0)
        + C (L u v) * (if L u v = t then 1 else 0))
      = ∑ u, A u + ∑ v, B v + (Fintype.card G : K) * C t := by
  have h : ∑ u, ∑ v, (A u * (if L u v = t then 1 else 0) + B v * (if L u v = t then 1 else 0)
        + C (L u v) * (if L u v = t then 1 else 0))
      = (∑ u, A u) * (∑ s : G, (if s = t then (1 : K) else 0))
        + (∑ v, B v) * (∑ s : G, (if s = t then (1 : K) else 0))
        + (Fintype.card G : K) * ∑ s : G, C s * (if s = t then (1 : K) else 0) :=
    symbol_sum_general L hrow hcol A B C (fun s => if s = t then 1 else 0)
  have e1 : ∑ s : G, (if s = t then (1 : K) else 0) = 1 := by simp
  have e2 : ∑ s : G, C s * (if s = t then (1 : K) else 0) = C t := by simp
  rw [e1, e2, mul_one, mul_one] at h
  exact h

omit [AddCommGroup G] in
/-- If `q` is even and the characteristic is 2, the sum over a symbol class is
`∑ A + ∑ B`, independently of the symbol. -/
theorem symbol_sum_even [Fintype G] [DecidableEq G] (h2 : (2 : K) = 0)
    (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K) (t : G)
    (k : ℕ) (hk : Fintype.card G = 2 * k) :
    ∑ u, ∑ v, (A u * (if L u v = t then 1 else 0) + B v * (if L u v = t then 1 else 0)
        + C (L u v) * (if L u v = t then 1 else 0))
      = ∑ u, A u + ∑ v, B v := by
  rw [symbol_sum L hrow hcol A B C t, hk]
  push_cast
  linear_combination (k : K) * C t * h2

/-- **Lemma 4.29 (hull criterion).**  With `a = ∑ A`, `b = ∑ B`, `c = ∑ C` (the
parities of `|A_1|, |B_1|, |C_1|`), the row sums `b + c`, the column sums
`a + c` and the symbol-class sums `a + b` of `F` all vanish if and only if
`a = b = c`.  Together with `row_sum_even`, `col_sum_even` and
`symbol_sum_even` this says: `F ∈ Hull(C_L)` iff `a ≡ b ≡ c (mod 2)`. -/
theorem hull_parity_criterion (h2 : (2 : K) = 0) (a b c : K) :
    (b + c = 0 ∧ a + c = 0 ∧ a + b = 0) ↔ (a = b ∧ b = c) := by
  constructor
  · rintro ⟨hbc, hac, -⟩
    exact ⟨by linear_combination hac - hbc, by linear_combination hbc - c * h2⟩
  · rintro ⟨hab, hbc⟩
    exact ⟨by linear_combination hbc + c * h2,
      by linear_combination hab + hbc + c * h2,
      by linear_combination hab + b * h2⟩

/-! ## Theorem 4.15 (converse, the pairing step) -/

omit [AddCommGroup G] in
/-- The symbols `s1 = L u v`, `s2 = L u v'`, `s3 = L u' v`, `s4 = L u' v'` of a
rectangle satisfy `s1 ≠ s2` and `s1 ≠ s3` by the Latin property.  If the
rectangle satisfies all symbol checks, then `s1 = s4` and `s2 = s3`, i.e. the
rectangle is an intercalate. -/
theorem rectangle_pairs_off (s1 s2 s3 s4 : G) (h12 : s1 ≠ s2) (h13 : s1 ≠ s3)
    (h : ∀ C : G → ZMod 2, C s1 + C s2 + C s3 + C s4 = 0) :
    s1 = s4 ∧ s2 = s3 := by
  classical
  have h14 : s1 = s4 := by
    by_contra hne
    have hC : (if s1 = s1 then (1 : ZMod 2) else 0) + (if s2 = s1 then 1 else 0)
        + (if s3 = s1 then 1 else 0) + (if s4 = s1 then 1 else 0) = 0 :=
      h (fun s => if s = s1 then 1 else 0)
    have c1 : (if s1 = s1 then (1 : ZMod 2) else 0) = 1 := by simp
    have c2 : (if s2 = s1 then (1 : ZMod 2) else 0) = 0 := by simp [h12.symm]
    have c3 : (if s3 = s1 then (1 : ZMod 2) else 0) = 0 := by simp [h13.symm]
    have c4 : (if s4 = s1 then (1 : ZMod 2) else 0) = 0 := by
      simp [Ne.symm hne]
    rw [c1, c2, c3, c4] at hC
    exact absurd hC (by decide)
  have h42 : s4 ≠ s2 := by
    rw [← h14]
    exact h12
  have h23 : s2 = s3 := by
    by_contra hne
    have hC : (if s1 = s2 then (1 : ZMod 2) else 0) + (if s2 = s2 then 1 else 0)
        + (if s3 = s2 then 1 else 0) + (if s4 = s2 then 1 else 0) = 0 :=
      h (fun s => if s = s2 then 1 else 0)
    have c1 : (if s1 = s2 then (1 : ZMod 2) else 0) = 0 := by simp [h12]
    have c2 : (if s2 = s2 then (1 : ZMod 2) else 0) = 1 := by simp
    have c3 : (if s3 = s2 then (1 : ZMod 2) else 0) = 0 := by
      simp [Ne.symm hne]
    have c4 : (if s4 = s2 then (1 : ZMod 2) else 0) = 0 := by simp [h42]
    rw [c1, c2, c3, c4] at hC
    exact absurd hC (by decide)
  exact ⟨h14, h23⟩

/-! ## Proposition 4.17 (the counting step of the bound on `I(L)`) -/

omit [AddCommGroup G] in
/-- Two rows `u, u'` and a column `v` lie in at most one intercalate: the
second column `v'` is determined by `L u v' = L u' v`.  Hence there are at
most `q/2` intercalates on a given pair of rows, and
`I(L) ≤ C(q,2) · q/2 = q²(q-1)/4`. -/
theorem intercalate_unique_column (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (u u' v v' v'' : G)
    (e : L u v' = L u' v) (e' : L u v'' = L u' v) : v' = v'' :=
  (hrow u).injective (e.trans e'.symm)

/-! ## Theorem 3.2: the weight of a word of `C_RC^⊥` -/

/-- For `F(u,v) = A(u) + B(v)` with `0/1` lifts `α, β` of `A, B`, the weight is
`q(a+b) - 2ab = a(q-b) + b(q-a)`.  (Special case `γ = 0` of the weight formula.) -/
theorem weight_formula_rc [Fintype G] (α β : G → ℤ)
    (hα : ∀ u, α u = 0 ∨ α u = 1) (hβ : ∀ v, β v = 0 ∨ β v = 1) :
    ∑ u, ∑ v, (α u + β v) % 2
      = (Fintype.card G : ℤ) * (∑ u, α u + ∑ v, β v)
        - 2 * ((∑ u, α u) * (∑ v, β v)) := by
  have h := weight_formula (fun u v : G => u + v) dyadic_row_bijective
    dyadic_col_bijective α β (fun _ => 0) hα hβ (fun _ => Or.inl rfl)
  simpa using h

/-! ## Proposition 3.9: the other symmetries of the dyadic table -/

/-- The shear `(u,v) ↦ (u, u+v)` exchanges columns and dyadic diagonals:
the new label `u + (u+v)` is the old column `v`. -/
theorem shear_label (hG : ∀ x : G, x + x = 0) (u v : G) : u + (u + v) = v := by
  rw [← add_assoc, hG u, zero_add]

/-- A linear map `T` acting diagonally, `(u,v) ↦ (Tu,Tv)`, maps the diagonal
`D_t` to `D_{Tt}`. -/
theorem diagonal_map (T : G →+ G) (u v : G) : T u + T v = T (u + v) :=
  (map_add T u v).symm

/-! ## Theorem 4.34, Step 2 (completed): `|φ⁻¹(1)| = q/2` -/

omit [AddCommGroup G] in
/-- Let `ψ : G → ℤ` be the `0/1` lift of a nonzero loop homomorphism `φ` and
let `φ(u0) = 1`.  Then `ψ(L u0 v) = 1 - ψ(v)` for all `v`, and consequently
`2 |φ⁻¹(1)| = q`. -/
theorem half_count [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (u0 : G) (ψ : G → ℤ)
    (hψ : ∀ v, ψ (L u0 v) = 1 - ψ v) :
    2 * ∑ v, ψ v = (Fintype.card G : ℤ) := by
  have h1 : ∑ v, ψ (L u0 v) = ∑ v, ψ v := (hrow u0).sum_comp ψ
  have h2 : ∑ v, ψ (L u0 v) = ∑ v, (1 - ψ v) :=
    Finset.sum_congr rfl (fun v _ => hψ v)
  have h3 : ∑ v : G, (1 - ψ v) = (Fintype.card G : ℤ) - ∑ v, ψ v := by
    rw [Finset.sum_sub_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  linarith

/-! ## Theorem 4.27: the Gram matrix of the lines is `(J_3 - I_3) ⊗ J_q`

The lines are the indicator functions of `R_u`, `C_v`, `T_t` on the cells.
We compute their inner products over any commutative ring `K`:
two lines of different classes meet once, two distinct parallel lines are
disjoint, and a line has `q` points (which is `0` in `K` when `q` is even and
`2 = 0`). -/

omit [AddCommGroup G] in
theorem ind_sum [Fintype G] [DecidableEq G] (u : G) :
    ∑ x : G, (if x = u then (1 : K) else 0) = 1 := by
  simp

omit [AddCommGroup G] in
/-- `⟨R_u, C_v⟩ = 1`. -/
theorem gram_row_col [Fintype G] [DecidableEq G] (u v : G) :
    ∑ x : G, ∑ y : G, (if x = u then (1 : K) else 0) * (if y = v then (1 : K) else 0)
      = 1 := by
  have s : ∑ x : G, ∑ y : G,
        (if x = u then (1 : K) else 0) * (if y = v then (1 : K) else 0)
      = (∑ x : G, (if x = u then (1 : K) else 0))
        * (∑ y : G, (if y = v then (1 : K) else 0)) := by
    rw [Finset.sum_mul]
    simp only [Finset.mul_sum]
  rw [s, ind_sum, ind_sum, mul_one]

omit [AddCommGroup G] in
/-- `⟨R_u, T_t⟩ = 1`. -/
theorem gram_row_sym [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (u t : G) :
    ∑ x : G, ∑ y : G,
        (if x = u then (1 : K) else 0) * (if L x y = t then (1 : K) else 0)
      = 1 := by
  have s : ∑ x : G, ∑ y : G,
        (if x = u then (1 : K) else 0) * (if L x y = t then (1 : K) else 0)
      = (∑ x : G, (if x = u then (1 : K) else 0))
        * (∑ z : G, (if z = t then (1 : K) else 0)) := by
    rw [Finset.sum_mul]
    have h : ∀ x, ∑ y : G, (if L x y = t then (1 : K) else 0)
        = ∑ z : G, (if z = t then (1 : K) else 0) :=
      fun x => (hrow x).sum_comp (fun z => if z = t then (1 : K) else 0)
    simp only [← Finset.mul_sum, h]
  rw [s, ind_sum, ind_sum, mul_one]

omit [AddCommGroup G] in
/-- `⟨C_v, T_t⟩ = 1`. -/
theorem gram_col_sym [Fintype G] [DecidableEq G] (L : G → G → G)
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (v t : G) :
    ∑ x : G, ∑ y : G,
        (if y = v then (1 : K) else 0) * (if L x y = t then (1 : K) else 0)
      = 1 := by
  have s : ∑ x : G, ∑ y : G,
        (if y = v then (1 : K) else 0) * (if L x y = t then (1 : K) else 0)
      = (∑ y : G, (if y = v then (1 : K) else 0))
        * (∑ z : G, (if z = t then (1 : K) else 0)) := by
    rw [Finset.sum_comm, Finset.sum_mul]
    have h : ∀ y, ∑ x : G, (if L x y = t then (1 : K) else 0)
        = ∑ z : G, (if z = t then (1 : K) else 0) :=
      fun y => (hcol y).sum_comp (fun z => if z = t then (1 : K) else 0)
    simp only [← Finset.mul_sum, h]
  rw [s, ind_sum, ind_sum, mul_one]

omit [AddCommGroup G] in
/-- `⟨R_u, R_u'⟩ = 0` for two distinct rows (disjoint parallel lines). -/
theorem gram_row_row [Fintype G] [DecidableEq G] (u u' : G) (huu' : u ≠ u') :
    ∑ x : G, ∑ _y : G,
        (if x = u then (1 : K) else 0) * (if x = u' then (1 : K) else 0)
      = 0 := by
  apply Finset.sum_eq_zero
  intro x _
  apply Finset.sum_eq_zero
  intro y _
  by_cases hx : x = u
  · have hx' : x ≠ u' := by
      rw [hx]
      exact huu'
    simp [hx']
  · simp [hx]

omit [AddCommGroup G] in
/-- A line has `q` points: `⟨R_u, R_u⟩ = q`, which vanishes in `K` when `q` is
even and `2 = 0`. -/
theorem gram_row_self [Fintype G] [DecidableEq G] (u : G) :
    ∑ x : G, ∑ _y : G, (if x = u then (1 : K) else 0) = (Fintype.card G : K) := by
  rw [Finset.sum_comm]
  simp only [ind_sum, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

/-! ## Theorem 4.15: a line meeting the support meets it at least twice -/

omit [AddCommGroup G] in
/-- If the entries `x v` along a line sum to zero and one of them is nonzero,
then a second one is nonzero.  Applied to the rows and the columns of a
codeword of `C_L`, this excludes weights 1, 2, 3 and shows that the support of
a word of weight 4 is a rectangle; `rectangle_pairs_off` then shows that the
rectangle is an intercalate. -/
theorem line_second_cell [Fintype G] (x : G → K) (hsum : ∑ v, x v = 0) (v : G)
    (hv : x v ≠ 0) : ∃ v', v' ≠ v ∧ x v' ≠ 0 := by
  by_contra hcon
  push Not at hcon
  apply hv
  rw [← hsum]
  exact (Finset.sum_eq_single v (fun b _ hb => hcon b hb)
    (fun h => absurd (Finset.mem_univ v) h)).symm

/-! ## Theorem 3.2: the minimum weight of `C_RC^⊥` -/

/-- A word `F = A + B` of `C_RC^⊥` with `a = |A_1|`, `b = |B_1|` has weight
`q(a+b) - 2ab` (`weight_formula_rc`).  After replacing `(A,B)` by `(A+1,B+1)`
we may assume `a + b ≤ q`, and then a nonzero word has weight at least `q`. -/
theorem rc_min_weight (q a b : ℤ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b ≤ q)
    (hpos : 1 ≤ a + b) : q ≤ q * (a + b) - 2 * (a * b) := by
  rcases eq_or_lt_of_le ha with h | h
  · subst h
    nlinarith [mul_nonneg (show (0 : ℤ) ≤ q by omega) (show (0 : ℤ) ≤ b - 1 by omega)]
  · rcases eq_or_lt_of_le hb with h' | h'
    · subst h'
      nlinarith [mul_nonneg (show (0 : ℤ) ≤ q by omega)
        (show (0 : ℤ) ≤ a - 1 by omega)]
    · nlinarith [mul_nonneg (show (0 : ℤ) ≤ a - 1 by omega)
          (show (0 : ℤ) ≤ q - b by omega),
        mul_nonneg (show (0 : ℤ) ≤ b by omega) (show (0 : ℤ) ≤ q - a - 1 by omega)]

/-! ## Lemma 4.25 (i): weight and the `±1` sum -/

omit [AddCommGroup G] in
/-- If `f u v ∈ {0,1}` is the value of `F` at the cell `(u,v)`, then
`T = ∑ (-1)^{F(u,v)} = ∑ (1 - 2 f u v) = q² - 2 wt(F)`, i.e.
`wt(F) = (q² - T)/2`. -/
theorem walsh_weight [Fintype G] (f : G → G → ℤ) :
    ∑ u, ∑ v, (1 - 2 * f u v)
      = (Fintype.card G : ℤ) * (Fintype.card G : ℤ) - 2 * ∑ u, ∑ v, f u v := by
  have a : ∀ u, ∑ v, (1 - 2 * f u v)
      = (Fintype.card G : ℤ) - 2 * ∑ v, f u v := by
    intro u
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  simp only [a]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-! ## Remark 4.3 (ii): a subsquare of order `q/2` gives a dependency -/

omit [AddCommGroup G] in
/-- Let `P, Q, R` be the row set `U`, the column set `V` and the symbol set `T`
of a subsquare of order `q/2`, so that `L u v ∈ T` exactly when `u ∈ U` and
`v ∈ V`, or `u ∉ U` and `v ∉ V`.  Then the indicator functions of the three
complements form a dependency among the lines, in characteristic 2.  Hence
`h(L) ≥ 1`. -/
theorem subsquare_dependency (h2 : (2 : K) = 0) (L : G → G → G)
    (P Q R : G → Prop) [DecidablePred P] [DecidablePred Q] [DecidablePred R]
    (hL : ∀ u v, R (L u v) ↔ (P u ↔ Q v)) (u v : G) :
    (if P u then (0 : K) else 1) + (if Q v then (0 : K) else 1)
      + (if R (L u v) then (0 : K) else 1) = 0 := by
  by_cases hp : P u
  · by_cases hq : Q v
    · -- u ∈ U, v ∈ V
      have hr : R (L u v) := (hL u v).mpr ⟨fun _ => hq, fun _ => hp⟩
      have e1 : (if P u then (0 : K) else 1) = 0 := by simp [hp]
      have e2 : (if Q v then (0 : K) else 1) = 0 := by simp [hq]
      have e3 : (if R (L u v) then (0 : K) else 1) = 0 := by simp [hr]
      rw [e1, e2, e3]
      ring
    · -- u ∈ U, v ∉ V
      have hr : ¬ R (L u v) := fun hr => hq (((hL u v).mp hr).mp hp)
      have e1 : (if P u then (0 : K) else 1) = 0 := by simp [hp]
      have e2 : (if Q v then (0 : K) else 1) = 1 := by simp [hq]
      have e3 : (if R (L u v) then (0 : K) else 1) = 1 := by simp [hr]
      rw [e1, e2, e3]
      linear_combination h2
  · by_cases hq : Q v
    · -- u ∉ U, v ∈ V
      have hr : ¬ R (L u v) := fun hr => hp (((hL u v).mp hr).mpr hq)
      have e1 : (if P u then (0 : K) else 1) = 1 := by simp [hp]
      have e2 : (if Q v then (0 : K) else 1) = 0 := by simp [hq]
      have e3 : (if R (L u v) then (0 : K) else 1) = 1 := by simp [hr]
      rw [e1, e2, e3]
      linear_combination h2
    · -- u ∉ U, v ∉ V
      have hr : R (L u v) :=
        (hL u v).mpr ⟨fun hp' => absurd hp' hp, fun hq' => absurd hq' hq⟩
      have e1 : (if P u then (0 : K) else 1) = 1 := by simp [hp]
      have e2 : (if Q v then (0 : K) else 1) = 1 := by simp [hq]
      have e3 : (if R (L u v) then (0 : K) else 1) = 0 := by simp [hr]
      rw [e1, e2, e3]
      linear_combination h2

/-! ## Lemma 4.21: a word of weight `< q` meets every line evenly -/

omit [AddCommGroup G] in
/-- If `q` is even, the characteristic is 2, and some row `u0` misses the
support of `F(u,v) = A(u) + B(v) + C(L(u,v))` (which is the case as soon as
`wt(F) < q`), then `F` sums to zero along every row.  The same holds for
columns and symbol classes, so that `supp(F) ∈ C_L`. -/
theorem row_even_of_missing_row [Fintype G] (h2 : (2 : K) = 0) (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (A B C : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G)
    (hmiss : ∀ v, A u0 + B v + C (L u0 v) = 0) (u : G) :
    ∑ v, (A u + B v + C (L u v)) = 0 := by
  rw [row_sum_even h2 L hrow A B C u k hk,
    ← row_sum_even h2 L hrow A B C u0 k hk]
  exact Finset.sum_eq_zero (fun v _ => hmiss v)

/-! ## Proposition 4.17 (equality case): the left translations commute -/

/-- In the equality case of Proposition 4.17 the left translations `λ_u` and
the products `λ_u λ_u'` are involutions.  Involutions whose product is an
involution commute; hence the group generated by the `λ_u` is an elementary
abelian 2-group. -/
theorem involutions_commute {M : Type*} [Group M] (a b : M) (ha : a * a = 1)
    (hb : b * b = 1) (hab : a * b * (a * b) = 1) : a * b = b * a := by
  have h1 : a⁻¹ = a := inv_eq_of_mul_eq_one_right ha
  have h3 : b⁻¹ = b := inv_eq_of_mul_eq_one_right hb
  have h4 : (a * b)⁻¹ = a * b := inv_eq_of_mul_eq_one_right hab
  rw [mul_inv_rev, h1, h3] at h4
  exact h4.symm

/-! ## Theorem 4.24: the character sum estimate

The Walsh transform enters through the identities of Lemma 4.25, which are
standard Fourier analysis on `F_2^m` and are taken as hypotheses here:

* (ii)  `q T = ∑_s f̂(s) ĝ(s) ĥ(s)`;
* (iii) Parseval: `∑_s f̂(s)² = q²`, and likewise for `ĝ`;
* (iv)  `f̂(s)` is an integer `≡ q (mod 2)` with `|f̂(s)| ≤ q`, and `|f̂(s)| = q`
        iff `f` is `±` a character.

Below `f, g, h` stand for the Walsh transforms, indexed by a finite type `S`. -/

/-- Pointwise bound: if `|h| ≤ c` then `x y h ≤ c (x² + y²)/2`. -/
theorem triple_bound (x y h c : ℝ) (h1 : -c ≤ h) (h3 : h ≤ c) :
    x * y * h ≤ c * (x ^ 2 + y ^ 2) / 2 := by
  have hc : 0 ≤ c := by linarith
  rcases le_total 0 (x * y) with hxy | hxy
  · have e1 : x * y * h ≤ x * y * c := mul_le_mul_of_nonneg_left h3 hxy
    have e2 : 0 ≤ c * (x - y) ^ 2 := mul_nonneg hc (sq_nonneg _)
    nlinarith [e1, e2]
  · have e1 : x * y * h ≤ x * y * (-c) := mul_le_mul_of_nonpos_left h1 hxy
    have e2 : 0 ≤ c * (x + y) ^ 2 := mul_nonneg hc (sq_nonneg _)
    nlinarith [e1, e2]

/-- **Theorem 4.24, Step 1.**  If `ĥ` is not `±` a character, so that
`|ĥ(s)| ≤ q - 2` for all `s`, then Parseval for `f̂` and `ĝ` gives
`∑ f̂ ĝ ĥ ≤ (q - 2) q²`, i.e. `T ≤ q (q - 2)`.
(The paper uses Cauchy–Schwarz; here `|xy| ≤ (x² + y²)/2` suffices.) -/
theorem walsh_step1 {S : Type*} [Fintype S] (f g h : S → ℝ) (q : ℝ)
    (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hh : ∀ s, |h s| ≤ q - 2) :
    ∑ s, f s * g s * h s ≤ (q - 2) * q ^ 2 := by
  have e : ∑ s, (q - 2) * (f s ^ 2 + g s ^ 2) / 2
      = (q - 2) * (∑ s, f s ^ 2 + ∑ s, g s ^ 2) / 2 := by
    rw [← Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_div]
  calc ∑ s, f s * g s * h s
      ≤ ∑ s, (q - 2) * (f s ^ 2 + g s ^ 2) / 2 :=
        Finset.sum_le_sum (fun s _ => triple_bound (f s) (g s) (h s) (q - 2)
          (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2)
    _ = (q - 2) * q ^ 2 := by
        rw [e, hf, hg]
        ring

/-- From a bound `q T ≤ (q - c) q²` on the character sum and
`wt(F) = (q² - T)/2` (Lemma 4.25 (i), `walsh_weight`) we get `wt(F) ≥ c q / 2`.
With `c = 2` this is `wt(F) ≥ q` (Theorem 4.24); with `c = 4` it is
`wt(F) ≥ 2q` (Theorem 4.31). -/
theorem weight_ge_of_T (q T wt c : ℝ) (hq : 0 < q)
    (hT : q * T ≤ (q - c) * q ^ 2) (hw : 2 * wt = q ^ 2 - T) :
    c * q ≤ 2 * wt := by
  have hT' : T ≤ (q - c) * q := by
    have h1 : q * T ≤ q * ((q - c) * q) := by
      rw [show q * ((q - c) * q) = (q - c) * q ^ 2 by ring]
      exact hT
    exact le_of_mul_le_mul_left h1 hq
  nlinarith [hT', hw]

/-- **Theorem 4.24, Steps 1 and conclusion.**  Under the hypotheses of
`walsh_step1`, every word has weight at least `q`. -/
theorem dyadic_dual_min_weight {S : Type*} [Fintype S] (f g h : S → ℝ)
    (q T wt : ℝ) (hq : 0 < q)
    (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hh : ∀ s, |h s| ≤ q - 2)
    (hconv : q * T = ∑ s, f s * g s * h s) (hw : 2 * wt = q ^ 2 - T) :
    q ≤ wt := by
  have h1 : q * T ≤ (q - 2) * q ^ 2 := by
    rw [hconv]
    exact walsh_step1 f g h q hf hg hh
  have h3 := weight_ge_of_T q T wt 2 hq h1 hw
  linarith

/-- **Theorem 4.24, Step 2.**  If all three functions are `±` characters then
`T ∈ {0, ±q²}`; when `T = 0` the weight is `q²/2 ≥ 2q` for `q ≥ 4`. -/
theorem step2_weight (q wt : ℝ) (hq : 4 ≤ q) (hw : 2 * wt = q ^ 2) :
    2 * q ≤ wt := by
  nlinarith [mul_le_mul_of_nonneg_right hq (show (0 : ℝ) ≤ q by linarith)]

/-- **Theorem 4.24, Step 3.**  If `|ĥ(s)| = q - 2` on a set of `n` values of
`s`, Parseval gives `n (q-2)² ≤ q²`; for `q ≥ 8` this forces `n ≤ 1`. -/
theorem step3_count (q n : ℤ) (hq : 8 ≤ q) (h : n * (q - 2) ^ 2 ≤ q ^ 2) :
    n ≤ 1 := by
  by_contra hn
  have hn2 : 2 ≤ n := by omega
  have h1 : 2 * (q - 2) ^ 2 ≤ n * (q - 2) ^ 2 :=
    mul_le_mul_of_nonneg_right hn2 (sq_nonneg _)
  nlinarith [mul_le_mul_of_nonneg_left hq (show (0 : ℤ) ≤ q by omega)]

/-- **Theorem 4.24, Step 3.**  If `a = |ĝ(s_0)|` and `b = |ĥ(s_0)|` are
integers `≡ q (mod 2)` in `[0, q]` with `a b = q (q - 2)`, then
`{a, b} = {q, q - 2}`: one of the two functions is `±` a character and the
other differs from one in exactly one point. -/
theorem two_factor (q a b : ℤ) (hq : 3 ≤ q) (_ha0 : 0 ≤ a) (haq : a ≤ q)
    (hb0 : 0 ≤ b) (hbq : b ≤ q) (hap : a % 2 = q % 2) (hbp : b % 2 = q % 2)
    (hab : a * b = q * (q - 2)) :
    (a = q ∧ b = q - 2) ∨ (a = q - 2 ∧ b = q) := by
  have hq0 : q ≠ 0 := by omega
  by_cases h1 : a = q
  · left
    refine ⟨h1, ?_⟩
    rw [h1] at hab
    exact mul_left_cancel₀ hq0 hab
  · by_cases h3 : b = q
    · right
      refine ⟨?_, h3⟩
      rw [h3] at hab
      have h4 : q * a = q * (q - 2) := by
        rw [mul_comm]
        exact hab
      exact mul_left_cancel₀ hq0 h4
    · exfalso
      have ha' : a ≤ q - 2 := by omega
      have hb' : b ≤ q - 2 := by omega
      have h5 : a * b ≤ (q - 2) * (q - 2) := mul_le_mul ha' hb' hb0 (by omega)
      nlinarith [h5, hab]

/-! ## Theorem 4.31: the arithmetic of the case analysis -/

/-- The weights in the last case of the proof of Theorem 4.31: for
`T = q² - 6q + 12 - 8δ` with `δ = [x + y = w]` the weight is `3q - 6 + 4δ`,
i.e. `3q - 6` for three non-concurrent lines and `3q - 2` for concurrent ones. -/
theorem hull_last_case (q T wt δ : ℝ) (hT : T = q ^ 2 - 6 * q + 12 - 8 * δ)
    (hw : 2 * wt = q ^ 2 - T) : wt = 3 * q - 6 + 4 * δ := by
  linarith

/-- For `q ≥ 6` we have `2q ≤ 3q - 6`, so the minimum of the two candidate
weights is `2q` (for `q = 4` it is `3q - 6 = 6`). -/
theorem hull_min_is_two_q (q : ℤ) (hq : 6 ≤ q) : min (2 * q) (3 * q - 6) = 2 * q := by
  apply min_eq_left
  omega

/-! ## Theorem 4.23: the Latin square `L*`

`L*` is the dyadic table with the intercalate on the rows `0, a` and the
columns `0, a` switched: `L*(0,0) = L*(a,a) = a`, `L*(0,a) = L*(a,0) = 0`, and
`L*(u,v) = u + v` elsewhere. -/

/-- The switched table `L*`. -/
def lstar [DecidableEq G] (a u v : G) : G :=
  if (u = 0 ∨ u = a) ∧ (v = 0 ∨ v = a) then (if u = v then a else 0) else u + v

theorem lstar_special [DecidableEq G] (a u v : G)
    (h : (u = 0 ∨ u = a) ∧ (v = 0 ∨ v = a)) :
    lstar a u v = if u = v then a else 0 := by
  unfold lstar
  exact ite_eq_left h

theorem lstar_gen [DecidableEq G] (a u v : G)
    (h : ¬ ((u = 0 ∨ u = a) ∧ (v = 0 ∨ v = a))) : lstar a u v = u + v := by
  unfold lstar
  exact ite_eq_right h

theorem lstar_same [DecidableEq G] (a u : G) (hu : u = 0 ∨ u = a) :
    lstar a u u = a := by
  rw [lstar_special a u u ⟨hu, hu⟩]
  exact ite_eq_left rfl

theorem lstar_diff [DecidableEq G] (a u v : G) (hu : u = 0 ∨ u = a)
    (hv : v = 0 ∨ v = a) (huv : u ≠ v) : lstar a u v = 0 := by
  rw [lstar_special a u v ⟨hu, hv⟩]
  exact ite_eq_right huv

/-- `L*` is symmetric. -/
theorem lstar_comm [DecidableEq G] (a u v : G) : lstar a u v = lstar a v u := by
  by_cases h : (u = 0 ∨ u = a) ∧ (v = 0 ∨ v = a)
  · by_cases huv : u = v
    · rw [huv]
    · rw [lstar_diff a u v h.1 h.2 huv, lstar_diff a v u h.2 h.1 (Ne.symm huv)]
  · rw [lstar_gen a u v h, lstar_gen a v u (fun h' => h ⟨h'.2, h'.1⟩)]
    exact add_comm u v

/-- Every row of `L*` is an involution of `G`. -/
theorem lstar_involutive [DecidableEq G] (hG : ∀ x : G, x + x = 0) (a : G)
    (ha : a ≠ 0) (u : G) : Function.Involutive (lstar a u) := by
  intro v
  have ha' : (0 : G) ≠ a := Ne.symm ha
  by_cases hu : u = 0 ∨ u = a
  · by_cases hv : v = 0 ∨ v = a
    · rcases hu with hu0 | hua
      · rcases hv with hv0 | hva
        · rw [hu0, hv0, lstar_same a 0 (Or.inl rfl),
            lstar_diff a 0 a (Or.inl rfl) (Or.inr rfl) ha']
        · rw [hu0, hva, lstar_diff a 0 a (Or.inl rfl) (Or.inr rfl) ha',
            lstar_same a 0 (Or.inl rfl)]
      · rcases hv with hv0 | hva
        · rw [hua, hv0, lstar_diff a a 0 (Or.inr rfl) (Or.inl rfl) ha,
            lstar_diff a a 0 (Or.inr rfl) (Or.inl rfl) ha]
        · rw [hua, hva, lstar_same a a (Or.inr rfl), lstar_same a a (Or.inr rfl)]
    · have hv' : ¬ (u + v = 0 ∨ u + v = a) := by
        intro hw
        apply hv
        have e : v = u + (u + v) := (shear_label hG u v).symm
        rcases hw with hw | hw
        · rw [hw, add_zero] at e
          rcases hu with hu0 | hua
          · left
            rw [e, hu0]
          · right
            rw [e, hua]
        · rw [hw] at e
          rcases hu with hu0 | hua
          · right
            rw [e, hu0, zero_add]
          · left
            rw [e, hua, hG a]
      rw [lstar_gen a u v (fun h => hv h.2), lstar_gen a u (u + v) (fun h => hv' h.2)]
      exact shear_label hG u v
  · rw [lstar_gen a u v (fun h => hu h.1), lstar_gen a u (u + v) (fun h => hu h.1)]
    exact shear_label hG u v

/-- **Theorem 4.23.**  `L*` is a Latin square: every row is a bijection. -/
theorem lstar_row_bijective [DecidableEq G] (hG : ∀ x : G, x + x = 0) (a : G)
    (ha : a ≠ 0) (u : G) : Function.Bijective (lstar a u) :=
  (lstar_involutive hG a ha u).bijective

/-- **Theorem 4.23.**  `L*` is a Latin square: every column is a bijection. -/
theorem lstar_col_bijective [DecidableEq G] (hG : ∀ x : G, x + x = 0) (a : G)
    (ha : a ≠ 0) (v : G) : Function.Bijective (fun u => lstar a u v) := by
  have e : (fun u => lstar a u v) = lstar a v := funext (fun u => lstar_comm a u v)
  rw [e]
  exact lstar_row_bijective hG a ha v

/-- **Theorem 4.23, the value `z = 1`.**  Let `K = ker φ` be a subgroup of index
`2` and `a ∉ K`.  Among the cells of `K × K`, the only one whose symbol in `L*`
lies outside `K` is `(0,0)`.  With `A_1 = B_1 = K`, `C_1 = G ∖ K` this gives
`z = 1`, and `weight_formula` together with `weight_formula_cex` gives a word
of weight `4` in the net code of `L*`. -/
theorem lstar_z [DecidableEq G] (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1)
    (u v : G) (hu : φ u = 0) (hv : φ v = 0) :
    φ (lstar a u v) = 1 ↔ (u = 0 ∧ v = 0) := by
  have hua : u ≠ a := by
    intro h
    rw [h, hφa] at hu
    exact absurd hu (by decide)
  have hva : v ≠ a := by
    intro h
    rw [h, hφa] at hv
    exact absurd hv (by decide)
  constructor
  · intro h
    by_contra hcon
    have hgen : lstar a u v = u + v :=
      lstar_gen a u v
        (fun hc => hcon ⟨hc.1.resolve_right hua, hc.2.resolve_right hva⟩)
    rw [hgen, map_add, hu, hv] at h
    exact absurd h (by decide)
  · rintro ⟨h0, h0'⟩
    rw [h0, h0', lstar_same a 0 (Or.inl rfl)]
    exact hφa

/-! ## Theorem 4.15: the support of a word of weight 4 is a rectangle -/

theorem pair_ne_of_fst {α β : Type*} {a c : α} (b d : β) (h : a ≠ c) :
    (a, b) ≠ (c, d) :=
  fun e => h (congrArg Prod.fst e)

theorem pair_ne_of_snd {α β : Type*} (a c : α) {b d : β} (h : b ≠ d) :
    (a, b) ≠ (c, d) :=
  fun e => h (congrArg Prod.snd e)

/-- A finite set containing five distinct elements has at least five elements. -/
theorem five_le_card {α : Type*} (s : Finset α) (a b c d e : α)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hae : a ≠ e) (hbc : b ≠ c)
    (hbd : b ≠ d) (hbe : b ≠ e) (hcd : c ≠ d) (hce : c ≠ e) (hde : d ≠ e)
    (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) (he : e ∈ s) :
    5 ≤ s.card := by
  classical
  have hsub : ({a, b, c, d, e} : Finset α) ⊆ s := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with h | h | h | h | h <;> rw [h] <;> assumption
  have n1 : a ∉ ({b, c, d, e} : Finset α) := by simp [hab, hac, had, hae]
  have n2 : b ∉ ({c, d, e} : Finset α) := by simp [hbc, hbd, hbe]
  have n3 : c ∉ ({d, e} : Finset α) := by simp [hcd, hce]
  have hcard : ({a, b, c, d, e} : Finset α).card = 2 + 1 + 1 + 1 := by
    rw [Finset.card_insert_of_notMem n1, Finset.card_insert_of_notMem n2,
      Finset.card_insert_of_notMem n3, Finset.card_pair hde]
  have hle := Finset.card_le_card hsub
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.15 (the rectangle).**  Let `x` have all row sums and all column
sums zero and at most four nonzero entries.  If `x u v ≠ 0`, there are a second
row `u'` and a second column `v'` with `x` nonzero at all four cells of the
rectangle.  (Since these are four distinct cells, they are the whole support.)
Combined with `rectangle_pairs_off`, the rectangle is an intercalate. -/
theorem weight_four_rectangle [Fintype G] [DecidableEq K]
    (x : G → G → K) (hrow : ∀ u, ∑ v, x u v = 0) (hcol : ∀ v, ∑ u, x u v = 0)
    (u v : G) (huv : x u v ≠ 0)
    (hcard : (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0)).card ≤ 4) :
    ∃ u' v', u' ≠ u ∧ v' ≠ v ∧ x u v' ≠ 0 ∧ x u' v ≠ 0 ∧ x u' v' ≠ 0 := by
  classical
  obtain ⟨v', hv', hxv'⟩ := line_second_cell (fun c => x u c) (hrow u) v huv
  obtain ⟨u', hu', hxu'⟩ := line_second_cell (fun r => x r v) (hcol v) u huv
  obtain ⟨w, hw, hxw⟩ := line_second_cell (fun c => x u' c) (hrow u') v hxu'
  obtain ⟨u'', hu'', hxu''⟩ := line_second_cell (fun r => x r v') (hcol v') u hxv'
  by_cases h1 : u'' = u'
  · refine ⟨u', v', hu', hv', hxv', hxu', ?_⟩
    rw [← h1]
    exact hxu''
  · exfalso
    have m : ∀ r c : G, x r c ≠ 0 →
        (r, c) ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0) :=
      fun r c h => Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩
    have h5 := five_le_card
      (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0))
      (u, v) (u, v') (u', v) (u', w) (u'', v')
      (pair_ne_of_snd u u (Ne.symm hv'))
      (pair_ne_of_fst v v (Ne.symm hu'))
      (pair_ne_of_fst v w (Ne.symm hu'))
      (pair_ne_of_fst v v' (Ne.symm hu''))
      (pair_ne_of_fst v' v (Ne.symm hu'))
      (pair_ne_of_fst v' w (Ne.symm hu'))
      (pair_ne_of_fst v' v' (Ne.symm hu''))
      (pair_ne_of_snd u' u' (Ne.symm hw))
      (pair_ne_of_fst v v' (Ne.symm h1))
      (pair_ne_of_fst w v' (Ne.symm h1))
      (m u v huv) (m u v' hxv') (m u' v hxu') (m u' w hxw) (m u'' v' hxu'')
    omega

/-! ## Lemma 4.25 (iv): a sum of `q` signs -/

/-- A Walsh coefficient is a sum of `q` terms `±1`: it is an integer of
absolute value at most `q` and congruent to `q` modulo `2`. -/
theorem pm_sum_bound {S : Type*} [Fintype S] (ε : S → ℤ)
    (hε : ∀ s, ε s = 1 ∨ ε s = -1) :
    |∑ s, ε s| ≤ (Fintype.card S : ℤ) ∧
      (∑ s, ε s) % 2 = (Fintype.card S : ℤ) % 2 := by
  constructor
  · calc |∑ s, ε s| ≤ ∑ s, |ε s| := Finset.abs_sum_le_sum_abs _ _
      _ = ∑ _s : S, (1 : ℤ) :=
        Finset.sum_congr rfl (fun s _ => by
          rcases hε s with h | h <;> rw [h] <;> norm_num)
      _ = (Fintype.card S : ℤ) := by
        simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  · have h : (2 : ℤ) ∣ ∑ s, (ε s - 1) :=
      Finset.dvd_sum (fun s _ => by
        rcases hε s with h | h <;> rw [h] <;> norm_num)
    rw [Finset.sum_sub_distrib] at h
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at h
    omega

/-! ## Lemma 4.25 (ii), (iii): Parseval and the convolution identity

A *character table* of `G` is a family `χ : S → G → R` of functions, indexed by
a finite type `S`, which are multiplicative,

  `hmul : χ s (u + v) = χ s u * χ s v`,

and satisfy the orthogonality relations

  `hcol : ∑ s, χ s u * χ s v = if u = v then q else 0`   (columns),
  `hrowo : ∑ u, χ s u * χ s' u = if s = s' then q else 0` (rows).

For `G = F_2^m` the Walsh functions `χ_s(u) = (-1)^⟨s,u⟩` form such a table with
`q = 2^m`; this standard fact is the only hypothesis below.  The Walsh
transform of `f` is `f̂(s) = ∑ u, f u * χ s u`. -/

omit [AddCommGroup G] in
/-- **Lemma 4.25 (iii), Parseval.**  `∑_s f̂(s)² = q ∑_u f(u)²`.
For `f = ±1` the right-hand side is `q²`. -/
theorem walsh_parseval [Fintype G] [DecidableEq G] {R S : Type*} [CommRing R]
    [Fintype S] (χ : S → G → R) (q : R)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0) (f : G → R) :
    ∑ s, (∑ u, f u * χ s u) ^ 2 = q * ∑ u, f u ^ 2 := by
  have e1 : ∀ s, (∑ u, f u * χ s u) ^ 2
      = ∑ u, ∑ v, (f u * f v) * (χ s u * χ s v) := by
    intro s
    rw [sq, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by ring))
  have key : ∀ u v, ∑ s, (f u * f v) * (χ s u * χ s v)
      = (f u * f v) * (if u = v then q else 0) := by
    intro u v
    rw [← Finset.mul_sum, hcol u v]
  calc ∑ s, (∑ u, f u * χ s u) ^ 2
      = ∑ s, ∑ u, ∑ v, (f u * f v) * (χ s u * χ s v) :=
        Finset.sum_congr rfl (fun s _ => e1 s)
    _ = ∑ u, ∑ s, ∑ v, (f u * f v) * (χ s u * χ s v) := Finset.sum_comm
    _ = ∑ u, ∑ v, ∑ s, (f u * f v) * (χ s u * χ s v) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_comm)
    _ = ∑ u, ∑ v, (f u * f v) * (if u = v then q else 0) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => key u v))
    _ = ∑ u, f u * f u * q := Finset.sum_congr rfl (fun u _ => by simp)
    _ = q * ∑ u, f u ^ 2 := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl (fun u _ => by ring)

/-- **Lemma 4.25 (ii), the convolution identity.**
`∑_s f̂(s) ĝ(s) ĥ(s) = q ∑_{u,v} f(u) g(v) h(u+v) = q T`. -/
theorem walsh_triple [Fintype G] [DecidableEq G] {R S : Type*} [CommRing R]
    [Fintype S] (χ : S → G → R) (q : R)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0)
    (f g h : G → R) :
    ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      = q * ∑ u, ∑ v, f u * g v * h (u + v) := by
  have e1 : ∀ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      = ∑ u, ∑ v, ∑ w, (f u * g v * h w) * (χ s (u + v) * χ s w) := by
    intro s
    calc (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
        = (∑ u, ∑ v, f u * χ s u * (g v * χ s v)) * (∑ w, h w * χ s w) := by
          rw [Finset.sum_mul_sum]
      _ = ∑ u, (∑ v, f u * χ s u * (g v * χ s v)) * (∑ w, h w * χ s w) := by
          rw [Finset.sum_mul]
      _ = ∑ u, ∑ v, ∑ w, f u * χ s u * (g v * χ s v) * (h w * χ s w) :=
          Finset.sum_congr rfl (fun u _ => by rw [Finset.sum_mul_sum])
      _ = ∑ u, ∑ v, ∑ w, (f u * g v * h w) * (χ s (u + v) * χ s w) :=
          Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
            Finset.sum_congr rfl (fun w _ => by
              rw [hmul]
              ring)))
  have key : ∀ u v w, ∑ s, (f u * g v * h w) * (χ s (u + v) * χ s w)
      = (f u * g v * h w) * (if u + v = w then q else 0) := by
    intro u v w
    rw [← Finset.mul_sum, hcol (u + v) w]
  calc ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      = ∑ s, ∑ u, ∑ v, ∑ w, (f u * g v * h w) * (χ s (u + v) * χ s w) :=
        Finset.sum_congr rfl (fun s _ => e1 s)
    _ = ∑ u, ∑ s, ∑ v, ∑ w, (f u * g v * h w) * (χ s (u + v) * χ s w) := Finset.sum_comm
    _ = ∑ u, ∑ v, ∑ s, ∑ w, (f u * g v * h w) * (χ s (u + v) * χ s w) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_comm)
    _ = ∑ u, ∑ v, ∑ w, ∑ s, (f u * g v * h w) * (χ s (u + v) * χ s w) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
          Finset.sum_comm))
    _ = ∑ u, ∑ v, ∑ w, (f u * g v * h w) * (if u + v = w then q else 0) :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
          Finset.sum_congr rfl (fun w _ => key u v w)))
    _ = ∑ u, ∑ v, f u * g v * h (u + v) * q :=
        Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by simp))
    _ = q * ∑ u, ∑ v, f u * g v * h (u + v) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl (fun u _ => ?_)
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl (fun v _ => by ring)

/-- **Theorem 4.24, Step 2.**  For three characters `χ_{s1}, χ_{s2}, χ_{s3}`
the sum `T = ∑_{u,v} χ_{s1}(u) χ_{s2}(v) χ_{s3}(u+v)` is `q²` if
`s1 = s2 = s3` and `0` otherwise. -/
theorem walsh_three_characters [Fintype G] {R S : Type*} [CommRing R]
    [DecidableEq S] (χ : S → G → R) (q : R)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (s1 s2 s3 : S) :
    ∑ u, ∑ v, χ s1 u * χ s2 v * χ s3 (u + v)
      = (if s1 = s3 then q else 0) * (if s2 = s3 then q else 0) := by
  have e : ∑ u, ∑ v, χ s1 u * χ s2 v * χ s3 (u + v)
      = ∑ u, ∑ v, (χ s1 u * χ s3 u) * (χ s2 v * χ s3 v) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hmul]
      ring))
  have p : ∑ u, ∑ v, (χ s1 u * χ s3 u) * (χ s2 v * χ s3 v)
      = (∑ u, χ s1 u * χ s3 u) * (∑ v, χ s2 v * χ s3 v) := by
    rw [Finset.sum_mul]
    simp only [Finset.mul_sum]
  rw [e, p, hrowo s1 s3, hrowo s2 s3]

/-- **Theorem 4.24, Step 1, from a character table.**  Let `f, g, h : G → ℝ`
be the `±1` encodings of `A, B, C`, and suppose that `h` is not `±` a
character, i.e. `|ĥ(s)| ≤ q - 2` for all `s`.  Then
`wt(F) = (q² - T)/2 ≥ q`.  The only hypothesis besides this bound is the
existence of a character table. -/
theorem dyadic_dual_min_weight_of_characters [Fintype G] [DecidableEq G]
    {S : Type*} [Fintype S] (χ : S → G → ℝ) (q : ℝ) (hq : 0 < q)
    (hcard : (Fintype.card G : ℝ) = q)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0)
    (f g h : G → ℝ) (hf : ∀ u, f u ^ 2 = 1) (hg : ∀ v, g v ^ 2 = 1)
    (hh : ∀ s, |∑ w, h w * χ s w| ≤ q - 2) (wt : ℝ)
    (hw : 2 * wt = q ^ 2 - ∑ u, ∑ v, f u * g v * h (u + v)) :
    q ≤ wt := by
  have sq1 : ∀ k : G → ℝ, (∀ u, k u ^ 2 = 1) → ∑ u, k u ^ 2 = q := by
    intro k hk
    have e : ∑ u, k u ^ 2 = ∑ _u : G, (1 : ℝ) :=
      Finset.sum_congr rfl (fun u _ => hk u)
    rw [e]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    exact hcard
  have pf : ∑ s, (∑ u, f u * χ s u) ^ 2 = q ^ 2 := by
    rw [walsh_parseval χ q hcol f, sq1 f hf]
    ring
  have pg : ∑ s, (∑ v, g v * χ s v) ^ 2 = q ^ 2 := by
    rw [walsh_parseval χ q hcol g, sq1 g hg]
    ring
  exact dyadic_dual_min_weight (fun s => ∑ u, f u * χ s u)
    (fun s => ∑ v, g v * χ s v) (fun s => ∑ w, h w * χ s w) q
    (∑ u, ∑ v, f u * g v * h (u + v)) wt hq pf pg hh
    (walsh_triple χ q hmul hcol f g h).symm hw

/-! ## Proposition 4.17 (equality case): a transitive abelian group is regular -/

/-- A commutative group acting faithfully and transitively acts freely: the
stabiliser of every point is trivial.  In the equality case of Proposition
4.17 this is applied to the group generated by the left translations, which is
abelian by `involutions_commute`; it follows that this group has exactly `q`
elements, namely the translations themselves. -/
theorem regular_of_abelian_transitive {M X : Type*} [CommGroup M] [MulAction M X]
    [FaithfulSMul M X] [MulAction.IsPretransitive M X] (m : M) (x : X)
    (h : m • x = x) : m = 1 := by
  apply FaithfulSMul.eq_of_smul_eq_smul (α := X)
  intro y
  obtain ⟨n, rfl⟩ := MulAction.exists_smul_eq M x y
  rw [one_smul, smul_comm, h]

/-! ## The character table of `Z/2`

`Z/2` has a character table.  The character table `piChar` of `F_2^m`, which
discharges the hypotheses of `walsh_parseval`, `walsh_triple` and
`walsh_three_characters` for every `m`, is built from it below. -/

/-- The character table of `Z/2`: `χ_s(u) = (-1)^{su}`. -/
def zmod2Char (s u : ZMod 2) : ℤ := if s = 1 ∧ u = 1 then -1 else 1

theorem zmod2Char_mul :
    ∀ s u v : ZMod 2, zmod2Char s (u + v) = zmod2Char s u * zmod2Char s v := by
  decide

theorem zmod2Char_col :
    ∀ u v : ZMod 2,
      ∑ s : ZMod 2, zmod2Char s u * zmod2Char s v = if u = v then 2 else 0 := by
  decide

/-! ## Lemma 4.25 (iv), the case of equality -/

/-- If a sum of `q` signs equals `q`, all the signs are `+1`.  Applied to
`ε(u) = f(u) χ_s(u)`: `f̂(s) = q` forces `f = χ_s`, and `f̂(s) = -q` forces
`f = -χ_s`.  So `|f̂(s)| = q` exactly when `f` is `±` a character. -/
theorem pm_sum_eq_card {S : Type*} [Fintype S] (ε : S → ℤ)
    (hε : ∀ s, ε s = 1 ∨ ε s = -1) (h : ∑ s, ε s = (Fintype.card S : ℤ)) :
    ∀ s, ε s = 1 := by
  have h0 : ∑ s, (1 - ε s) = 0 := by
    rw [Finset.sum_sub_distrib, h]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, sub_self]
  have hnn : ∀ s ∈ (Finset.univ : Finset S), 0 ≤ 1 - ε s := by
    intro s _
    rcases hε s with h1 | h1 <;> rw [h1] <;> norm_num
  intro s
  have hs := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp h0 s (Finset.mem_univ s)
  linarith

/-! ## Proposition 4.17 (equality case): associativity -/

omit [AddCommGroup G] in
/-- In the equality case of Proposition 4.17 the group generated by the left
translations is regular (`regular_of_abelian_transitive`), so it consists of
the `q` translations themselves: the composite of two left translations is a
left translation.  Then the loop `(G, L)` is associative, hence a group in
which every element is an involution, i.e. an elementary abelian 2-group. -/
theorem assoc_of_translations_closed (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u)
    (hcl : ∀ u w, ∃ x, ∀ v, L u (L w v) = L x v) :
    ∀ u w v, L u (L w v) = L (L u w) v := by
  intro u w v
  obtain ⟨x, hx⟩ := hcl u w
  have hxe := hx e
  rw [hLe w, hLe x] at hxe
  rw [hx v, hxe]

/-! ## Theorem 4.23, completed: a word of weight 4 in the net code of `L*`

`K = ker φ` is a subgroup of index 2 and `a ∉ K`.  We take `A_1 = B_1 = K` and
`C_1 = G ∖ K`, with indicator functions `kerInd φ` and `cokerInd φ`. -/

theorem zmod2_cases : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide

/-- The indicator function of `K = ker φ`, with values in `ℤ`. -/
def kerInd (φ : G →+ ZMod 2) (x : G) : ℤ := if φ x = 0 then 1 else 0

/-- The indicator function of `G ∖ K`, with values in `ℤ`. -/
def cokerInd (φ : G →+ ZMod 2) (x : G) : ℤ := if φ x = 0 then 0 else 1

theorem kerInd_of_zero (φ : G →+ ZMod 2) (x : G) (h : φ x = 0) : kerInd φ x = 1 := by
  simp [kerInd, h]

theorem kerInd_of_ne (φ : G →+ ZMod 2) (x : G) (h : φ x ≠ 0) : kerInd φ x = 0 := by
  simp [kerInd, h]

theorem cokerInd_of_zero (φ : G →+ ZMod 2) (x : G) (h : φ x = 0) :
    cokerInd φ x = 0 := by
  simp [cokerInd, h]

theorem cokerInd_of_ne (φ : G →+ ZMod 2) (x : G) (h : φ x ≠ 0) :
    cokerInd φ x = 1 := by
  simp [cokerInd, h]

theorem kerInd_zero_or_one (φ : G →+ ZMod 2) (x : G) :
    kerInd φ x = 0 ∨ kerInd φ x = 1 := by
  by_cases h : φ x = 0
  · right
    exact kerInd_of_zero φ x h
  · left
    exact kerInd_of_ne φ x h

theorem cokerInd_zero_or_one (φ : G →+ ZMod 2) (x : G) :
    cokerInd φ x = 0 ∨ cokerInd φ x = 1 := by
  by_cases h : φ x = 0
  · left
    exact cokerInd_of_zero φ x h
  · right
    exact cokerInd_of_ne φ x h

/-- Translation by `a ∉ K` exchanges `K` and its complement. -/
theorem kerInd_shift (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1) (v : G) :
    kerInd φ (a + v) = 1 - kerInd φ v := by
  rcases zmod2_cases (φ v) with h | h
  · have e : φ (a + v) = 1 + 0 :=
      calc φ (a + v) = φ a + φ v := map_add φ a v
        _ = 1 + 0 := by rw [hφa, h]
    have h' : φ (a + v) ≠ 0 := by
      rw [e]
      decide
    simp [kerInd_of_ne φ _ h', kerInd_of_zero φ _ h]
  · have e : φ (a + v) = 1 + 1 :=
      calc φ (a + v) = φ a + φ v := map_add φ a v
        _ = 1 + 1 := by rw [hφa, h]
    have h0 : φ v ≠ 0 := by
      rw [h]
      decide
    have h' : φ (a + v) = 0 := e.trans (by decide)
    simp [kerInd_of_zero φ _ h', kerInd_of_ne φ _ h0]

/-- `|K| = q/2`. -/
theorem kerInd_sum [Fintype G] (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1) :
    2 * ∑ v, kerInd φ v = (Fintype.card G : ℤ) :=
  half_count (fun u v : G => u + v) dyadic_row_bijective a (kerInd φ)
    (kerInd_shift a φ hφa)

/-- `|G ∖ K| = q - |K|`. -/
theorem cokerInd_sum [Fintype G] (φ : G →+ ZMod 2) :
    ∑ t, cokerInd φ t = (Fintype.card G : ℤ) - ∑ t, kerInd φ t := by
  have e : ∀ t, cokerInd φ t = 1 - kerInd φ t := by
    intro t
    by_cases h : φ t = 0
    · simp [cokerInd_of_zero φ t h, kerInd_of_zero φ t h]
    · simp [cokerInd_of_ne φ t h, kerInd_of_ne φ t h]
  have e' : ∑ t, cokerInd φ t = ∑ t, (1 - kerInd φ t) :=
    Finset.sum_congr rfl (fun t _ => e t)
  rw [e', Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

/-- A cell other than `(0,0)` contributes nothing to `z`. -/
theorem lstar_term_zero [DecidableEq G] (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1)
    (u v : G) (hne : ¬ (u = 0 ∧ v = 0)) :
    kerInd φ u * kerInd φ v * cokerInd φ (lstar a u v) = 0 := by
  by_cases hu : φ u = 0
  · by_cases hv : φ v = 0
    · have hl : φ (lstar a u v) ≠ 1 :=
        fun h1 => hne ((lstar_z a φ hφa u v hu hv).mp h1)
      have hl0 : φ (lstar a u v) = 0 := (zmod2_cases _).resolve_right hl
      simp [cokerInd_of_zero φ _ hl0]
    · simp [kerInd_of_ne φ _ hv]
  · simp [kerInd_of_ne φ _ hu]

/-- **Theorem 4.23, `z = 1`.**  Exactly one cell of `K × K` carries a symbol of
`L*` outside `K`. -/
theorem lstar_z_sum [Fintype G] [DecidableEq G] (a : G) (φ : G →+ ZMod 2)
    (hφa : φ a = 1) :
    ∑ u, ∑ v, kerInd φ u * kerInd φ v * cokerInd φ (lstar a u v) = 1 := by
  have ha0 : φ a ≠ 0 := by
    rw [hφa]
    decide
  calc ∑ u, ∑ v, kerInd φ u * kerInd φ v * cokerInd φ (lstar a u v)
      = ∑ v, kerInd φ 0 * kerInd φ v * cokerInd φ (lstar a 0 v) :=
        Finset.sum_eq_single 0
          (fun u _ hu => Finset.sum_eq_zero (fun v _ =>
            lstar_term_zero a φ hφa u v (fun h => hu h.1)))
          (fun h => absurd (Finset.mem_univ 0) h)
    _ = kerInd φ 0 * kerInd φ 0 * cokerInd φ (lstar a 0 0) :=
        Finset.sum_eq_single 0
          (fun v _ hv => lstar_term_zero a φ hφa 0 v (fun h => hv h.2))
          (fun h => absurd (Finset.mem_univ 0) h)
    _ = 1 := by
        simp [lstar_same a 0 (Or.inl rfl), kerInd_of_zero φ 0 (map_zero φ),
          cokerInd_of_ne φ a ha0]

/-- **Theorem 4.23.**  Let `G` be an elementary abelian 2-group of order `q`,
`K = ker φ` a subgroup of index 2 and `a ∉ K`.  The word
`F(u,v) = 1_K(u) + 1_K(v) + 1_{G∖K}(L*(u,v))` of the net code of the Latin
square `L*` has weight exactly `4`, whatever `q` is.  Hence
`d(C_{L*}^⊥) ≤ 4 < q` for `q ≥ 8`: the minimum weight of a binary net code is
not bounded below by the order of the net. -/
theorem lstar_weight_four [Fintype G] [DecidableEq G] (hG : ∀ x : G, x + x = 0)
    (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1) :
    ∑ u, ∑ v, (kerInd φ u + kerInd φ v + cokerInd φ (lstar a u v)) % 2 = 4 := by
  have ha : a ≠ 0 := by
    intro h
    rw [h, map_zero] at hφa
    exact absurd hφa (by decide)
  have hk := kerInd_sum a φ hφa
  have hcard : (Fintype.card G : ℤ) = 2 * ∑ v, kerInd φ v := hk.symm
  rw [weight_formula (lstar a) (lstar_row_bijective hG a ha)
    (lstar_col_bijective hG a ha) (kerInd φ) (kerInd φ) (cokerInd φ)
    (kerInd_zero_or_one φ) (kerInd_zero_or_one φ) (cokerInd_zero_or_one φ),
    cokerInd_sum φ, lstar_z_sum a φ hφa, hcard]
  ring

/-! ## Theorem 4.24, Step 3: a sum of signs with one defect -/

/-- If a sum of `q` signs equals `q - 2`, exactly one sign is `-1`.  Applied to
`ε(w) = h(w) χ_{s_0}(w)`: `ĥ(s_0) = q - 2` means that `h` differs from the
character `χ_{s_0}` in exactly one point, i.e. that `C` differs from a function
`ℓ + const` in exactly one point. -/
theorem pm_sum_one_defect {S : Type*} [Fintype S] (ε : S → ℤ)
    (hε : ∀ s, ε s = 1 ∨ ε s = -1)
    (h : ∑ s, ε s = (Fintype.card S : ℤ) - 2) :
    ∃ s0, ε s0 = -1 ∧ ∀ s, s ≠ s0 → ε s = 1 := by
  classical
  have h2 : ∑ s, (1 - ε s) = 2 := by
    rw [Finset.sum_sub_distrib, h]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    ring
  have hnn : ∀ s ∈ (Finset.univ : Finset S), 0 ≤ 1 - ε s := by
    intro s _
    rcases hε s with h1 | h1 <;> rw [h1] <;> norm_num
  have hex : ∃ s0, ε s0 = -1 := by
    by_contra hno
    push Not at hno
    have hall : ∀ s, ε s = 1 := fun s => (hε s).resolve_right (hno s)
    have h0 : ∑ s, (1 - ε s) = 0 :=
      Finset.sum_eq_zero (fun s _ => by simp [hall s])
    linarith
  obtain ⟨s0, hs0⟩ := hex
  refine ⟨s0, hs0, fun s hs => ?_⟩
  by_contra hne
  have hs1 : ε s = -1 := (hε s).resolve_left hne
  have hle : ∑ i ∈ ({s, s0} : Finset S), (1 - ε i) ≤ ∑ i, (1 - ε i) :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      (fun i _ _ => hnn i (Finset.mem_univ i))
  rw [Finset.sum_pair hs, hs1, hs0, h2] at hle
  norm_num at hle

/-! ## Theorem 4.24, Step 3: one of the functions is a character -/

/-- **Theorem 4.24, Step 3.**  If `f = ε χ_{s0}` is `±` a character, then
`f̂ = ε q δ_{s0}` and the convolution identity collapses to
`q T = ε q ĝ(s0) ĥ(s0)`, i.e. `T = ε ĝ(s0) ĥ(s0)`. -/
theorem walsh_one_character [Fintype G] [DecidableEq G] {R S : Type*} [CommRing R]
    [Fintype S] [DecidableEq S] (χ : S → G → R) (q : R)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (ε : R) (s0 : S) (g h : G → R) :
    q * ∑ u, ∑ v, (ε * χ s0 u) * g v * h (u + v)
      = ε * q * (∑ v, g v * χ s0 v) * (∑ w, h w * χ s0 w) := by
  have e : ∀ s, ∑ u, (ε * χ s0 u) * χ s u = ε * (if s0 = s then q else 0) := by
    intro s
    rw [← hrowo s0 s, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun u _ => by ring)
  have e2 : ∑ s, ε * (if s0 = s then q else 0) * (∑ v, g v * χ s v)
        * (∑ w, h w * χ s w)
      = ε * (if s0 = s0 then q else 0) * (∑ v, g v * χ s0 v)
        * (∑ w, h w * χ s0 w) :=
    Finset.sum_eq_single s0 (fun s _ hs => by simp [Ne.symm hs])
      (fun hn => absurd (Finset.mem_univ s0) hn)
  have e3 := walsh_triple χ q hmul hcol (fun u => ε * χ s0 u) g h
  simp only [e] at e3
  rw [← e3, e2]
  simp

/-- **Theorem 4.24, Step 3 (conclusion, diagonals).**  Let `f = ε1 χ`, `g = ε2 χ`
be `±` the same character and let `h` agree with `ε3 χ` except at the single
point `t`, where the sign is reversed.  Then
`(-1)^{F(u,v)} = f(u) g(v) h(u+v) = ε1 ε2 ε3 (-1)^{[u+v = t]}`:
up to complement, `F` is the incidence vector of the dyadic diagonal `D_t`. -/
theorem diagonal_of_defect {R : Type*} [CommRing R] [DecidableEq G] (χ : G → R)
    (hmul : ∀ u v, χ (u + v) = χ u * χ v) (hsq : ∀ u, χ u ^ 2 = 1)
    (ε1 ε2 ε3 : R) (t : G) (f g h : G → R)
    (hf : ∀ u, f u = ε1 * χ u)
    (hg : ∀ v, g v = ε2 * χ v)
    (hh : ∀ w, h w = if w = t then -(ε3 * χ w) else ε3 * χ w)
    (u v : G) :
    f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * (if u + v = t then -1 else 1) := by
  rw [hf u, hg v, hh (u + v), hmul u v]
  by_cases c : u + v = t
  · have e1 : (if u + v = t then -(ε3 * (χ u * χ v)) else ε3 * (χ u * χ v))
        = -(ε3 * (χ u * χ v)) := by
      simp [c]
    have e2 : (if u + v = t then (-1 : R) else 1) = -1 := by simp [c]
    rw [e1, e2]
    linear_combination (-(ε1 * ε2 * ε3) * χ v ^ 2) * hsq u
      + (-(ε1 * ε2 * ε3)) * hsq v
  · have e1 : (if u + v = t then -(ε3 * (χ u * χ v)) else ε3 * (χ u * χ v)) = ε3 * (χ u * χ v) := by
      simp [c]
    have e2 : (if u + v = t then (-1 : R) else 1) = 1 := by simp [c]
    rw [e1, e2]
    linear_combination (ε1 * ε2 * ε3 * χ v ^ 2) * hsq u + (ε1 * ε2 * ε3) * hsq v

/-- **Theorem 4.24, Step 3 (conclusion, rows).**  If instead `f` is the function
with one reversed sign, at the point `t`, then `F` is, up to complement, the
incidence vector of the row `R_t`. -/
theorem row_of_defect {R : Type*} [CommRing R] [DecidableEq G] (χ : G → R)
    (hmul : ∀ u v, χ (u + v) = χ u * χ v) (hsq : ∀ u, χ u ^ 2 = 1)
    (ε1 ε2 ε3 : R) (t : G) (f g h : G → R)
    (hf : ∀ u, f u = if u = t then -(ε1 * χ u) else ε1 * χ u)
    (hg : ∀ v, g v = ε2 * χ v)
    (hh : ∀ w, h w = ε3 * χ w)
    (u v : G) :
    f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * (if u = t then -1 else 1) := by
  rw [hf u, hg v, hh (u + v), hmul u v]
  by_cases c : u = t
  · have e1 : (if u = t then -(ε1 * χ u) else ε1 * χ u) = -(ε1 * χ u) := by
      simp [c]
    have e2 : (if u = t then (-1 : R) else 1) = -1 := by simp [c]
    rw [e1, e2]
    linear_combination (-(ε1 * ε2 * ε3) * χ v ^ 2) * hsq u
      + (-(ε1 * ε2 * ε3)) * hsq v
  · have e1 : (if u = t then -(ε1 * χ u) else ε1 * χ u) = ε1 * χ u := by
      simp [c]
    have e2 : (if u = t then (-1 : R) else 1) = 1 := by simp [c]
    rw [e1, e2]
    linear_combination (ε1 * ε2 * ε3 * χ v ^ 2) * hsq u + (ε1 * ε2 * ε3) * hsq v

/-- **Theorem 4.24, Step 3 (conclusion, columns).**  If `g` is the function with
one reversed sign, at the point `t`, then `F` is, up to complement, the
incidence vector of the column `C_t`. -/
theorem column_of_defect {R : Type*} [CommRing R] [DecidableEq G] (χ : G → R)
    (hmul : ∀ u v, χ (u + v) = χ u * χ v) (hsq : ∀ u, χ u ^ 2 = 1)
    (ε1 ε2 ε3 : R) (t : G) (f g h : G → R)
    (hf : ∀ u, f u = ε1 * χ u)
    (hg : ∀ v, g v = if v = t then -(ε2 * χ v) else ε2 * χ v)
    (hh : ∀ w, h w = ε3 * χ w)
    (u v : G) :
    f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * (if v = t then -1 else 1) := by
  rw [hf u, hg v, hh (u + v), hmul u v]
  by_cases c : v = t
  · have e1 : (if v = t then -(ε2 * χ v) else ε2 * χ v) = -(ε2 * χ v) := by
      simp [c]
    have e2 : (if v = t then (-1 : R) else 1) = -1 := by simp [c]
    rw [e1, e2]
    linear_combination (-(ε1 * ε2 * ε3) * χ v ^ 2) * hsq u
      + (-(ε1 * ε2 * ε3)) * hsq v
  · have e1 : (if v = t then -(ε2 * χ v) else ε2 * χ v) = ε2 * χ v := by
      simp [c]
    have e2 : (if v = t then (-1 : R) else 1) = 1 := by simp [c]
    rw [e1, e2]
    linear_combination (ε1 * ε2 * ε3 * χ v ^ 2) * hsq u + (ε1 * ε2 * ε3) * hsq v

/-! ## Proposition 4.17 (equality case), without group theory

In the equality case every left translation `λ_u = L u` is an involution, and
so is every product `λ_u λ_w`.  We show directly that the translations then
commute and that the loop is associative: `(G, L)` is a group in which every
element is an involution, i.e. an elementary abelian 2-group. -/

omit [AddCommGroup G] in
/-- Involutive translations whose products are involutive commute. -/
theorem translations_commute (L : G → G → G) (hinv : ∀ u v, L u (L u v) = v)
    (hprod : ∀ u w v, L u (L w (L u (L w v))) = v) (u w y : G) :
    L w (L u y) = L u (L w y) := by
  have h := hprod u w y
  calc L w (L u y) = L w (L u (L u (L w (L u (L w y))))) := by rw [h]
    _ = L w (L w (L u (L w y))) := by rw [hinv u]
    _ = L u (L w y) := hinv w _

omit [AddCommGroup G] in
/-- If the left translations of a loop with right identity `e` commute, the
loop is associative. -/
theorem assoc_of_commuting_translations (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (hcomm : ∀ u w v, L u (L w v) = L w (L u v))
    (u w v : G) : L u (L w v) = L (L u w) v := by
  have h1 : L u (L w v) = L v (L u w) :=
    calc L u (L w v) = L u (L w (L v e)) := by rw [hLe v]
      _ = L u (L v (L w e)) := by rw [hcomm w v e]
      _ = L v (L u (L w e)) := hcomm u v (L w e)
      _ = L v (L u w) := by rw [hLe w]
  have h2 : L (L u w) v = L v (L u w) :=
    calc L (L u w) v = L (L u w) (L v e) := by rw [hLe v]
      _ = L v (L (L u w) e) := hcomm (L u w) v e
      _ = L v (L u w) := by rw [hLe (L u w)]
  rw [h1, h2]

omit [AddCommGroup G] in
/-- **Proposition 4.17, the equality case.**  If every left translation and
every product of two left translations is an involution, then `(G, L)` is
associative and commutative, and `L u u = e` for all `u`: it is an elementary
abelian 2-group, so `L` is the addition table of `F_2^m`. -/
theorem prop417_elementary_abelian (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (hinv : ∀ u v, L u (L u v) = v)
    (hprod : ∀ u w v, L u (L w (L u (L w v))) = v) :
    (∀ u w v, L u (L w v) = L (L u w) v) ∧ (∀ u w, L u w = L w u) ∧
      (∀ u, L u u = e) := by
  have hcomm : ∀ u w v, L u (L w v) = L w (L u v) :=
    fun u w v => translations_commute L hinv hprod w u v
  refine ⟨fun u w v => assoc_of_commuting_translations L e hLe hcomm u w v, ?_, ?_⟩
  · intro u w
    have h := hcomm u w e
    rw [hLe w, hLe u] at h
    exact h
  · intro u
    have h := hinv u e
    rw [hLe u] at h
    exact h

/-! ## Theorem 4.24, Step 3: equality forces a character -/

/-- The case of equality in `triple_bound`: if `|h| ≤ c`, `c > 0` and
`x y h = c (x² + y²)/2`, then `x² = y²`, and `h² = c²` unless `x = 0`. -/
theorem triple_bound_eq (x y h c : ℝ) (hc : 0 < c) (h1 : -c ≤ h) (h3 : h ≤ c)
    (heq : x * y * h = c * (x ^ 2 + y ^ 2) / 2) :
    x ^ 2 = y ^ 2 ∧ (x ≠ 0 → h ^ 2 = c ^ 2) := by
  rcases le_total 0 (x * y) with hxy | hxy
  · have e1 : x * y * h ≤ x * y * c := mul_le_mul_of_nonneg_left h3 hxy
    have e2 : 0 ≤ c * (x - y) ^ 2 := mul_nonneg hc.le (sq_nonneg _)
    have e3 : c * (x - y) ^ 2 = 0 := le_antisymm (by nlinarith [e1, heq]) e2
    have e3' : (x - y) ^ 2 = 0 := by
      rcases mul_eq_zero.mp e3 with h0 | h0
      · exact absurd h0 hc.ne'
      · exact h0
    have e3'' : x - y = 0 := (pow_eq_zero_iff (by norm_num : (2 : ℕ) ≠ 0)).mp e3'
    have e4 : x = y := by linarith
    refine ⟨by rw [e4], fun hx => ?_⟩
    have e5 : x * y * (c - h) = 0 := by nlinarith [e3, heq]
    have hxy0 : x * y ≠ 0 := by
      rw [← e4]
      exact mul_ne_zero hx hx
    have e6 : c - h = 0 := by
      rcases mul_eq_zero.mp e5 with h0 | h0
      · exact absurd h0 hxy0
      · exact h0
    have e7 : h = c := by linarith
    rw [e7]
  · have e1 : x * y * h ≤ x * y * (-c) := mul_le_mul_of_nonpos_left h1 hxy
    have e2 : 0 ≤ c * (x + y) ^ 2 := mul_nonneg hc.le (sq_nonneg _)
    have e3 : c * (x + y) ^ 2 = 0 := le_antisymm (by nlinarith [e1, heq]) e2
    have e3' : (x + y) ^ 2 = 0 := by
      rcases mul_eq_zero.mp e3 with h0 | h0
      · exact absurd h0 hc.ne'
      · exact h0
    have e3'' : x + y = 0 := (pow_eq_zero_iff (by norm_num : (2 : ℕ) ≠ 0)).mp e3'
    have e4 : x = -y := by linarith
    refine ⟨by rw [e4]; ring, fun hx => ?_⟩
    have e5 : x * y * (c + h) = 0 := by nlinarith [e3, heq]
    have hy : y ≠ 0 := by
      intro hy0
      apply hx
      rw [e4, hy0, neg_zero]
    have hxy0 : x * y ≠ 0 := mul_ne_zero hx hy
    have e6 : c + h = 0 := by
      rcases mul_eq_zero.mp e5 with h0 | h0
      · exact absurd h0 hxy0
      · exact h0
    have e7 : h = -c := by linarith
    rw [e7]
    ring

/-- **Theorem 4.24, Step 3 (first half).**  Let `q ≥ 8` and suppose equality
holds in Step 1, i.e. `∑ f̂ ĝ ĥ = (q - 2) q²` (equivalently `T = q(q-2)`,
`wt(F) = q`), where `|ĥ(s)| ≤ q - 2` for all `s`.  Then `|f̂(s0)| = q` for some
`s0`, so `f` is `±` a character (`pm_sum_eq_card`).

Proof: equality holds termwise, so `|ĥ(s)| = q - 2` wherever `f̂(s) ≠ 0`.  By
Parseval for `ĥ`, the number `n` of such `s` satisfies `n (q-2)² ≤ q²`, hence
`n ≤ 1` for `q ≥ 8`; and `n ≥ 1` by Parseval for `f̂`.  So `f̂` is supported at
a single point `s0`, where `f̂(s0)² = q²`. -/
theorem walsh_step3_character {S : Type*} [Fintype S] (f g h : S → ℝ) (q : ℝ)
    (hq : 8 ≤ q) (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hhP : ∑ s, h s ^ 2 = q ^ 2) (hh : ∀ s, |h s| ≤ q - 2)
    (heq : ∑ s, f s * g s * h s = (q - 2) * q ^ 2) :
    ∃ s0, f s0 ^ 2 = q ^ 2 := by
  classical
  have hc : (0 : ℝ) < q - 2 := by linarith
  have e : ∑ s, (q - 2) * (f s ^ 2 + g s ^ 2) / 2
      = (q - 2) * (∑ s, f s ^ 2 + ∑ s, g s ^ 2) / 2 := by
    rw [← Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_div]
  have hle : ∀ s ∈ (Finset.univ : Finset S),
      f s * g s * h s ≤ (q - 2) * (f s ^ 2 + g s ^ 2) / 2 :=
    fun s _ => triple_bound (f s) (g s) (h s) (q - 2)
      (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2
  have hsum : ∑ s, f s * g s * h s = ∑ s, (q - 2) * (f s ^ 2 + g s ^ 2) / 2 := by
    rw [heq, e, hf, hg]
    ring
  have ht : ∀ s, f s * g s * h s = (q - 2) * (f s ^ 2 + g s ^ 2) / 2 :=
    fun s => (Finset.sum_eq_sum_iff_of_le hle).mp hsum s (Finset.mem_univ s)
  have hdef : ∀ s, f s ≠ 0 → h s ^ 2 = (q - 2) ^ 2 :=
    fun s => (triple_bound_eq (f s) (g s) (h s) (q - 2) hc
      (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2 (ht s)).2
  have h1' : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2
      = ∑ _s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), (q - 2) ^ 2 :=
    Finset.sum_congr rfl (fun s hs => hdef s (Finset.mem_filter.mp hs).2)
  have h1 : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2
      = ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * (q - 2) ^ 2 := by
    rw [h1', Finset.sum_const, nsmul_eq_mul]
  have h2 : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2 ≤ ∑ s, h s ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun i _ _ => sq_nonneg _)
  have hN : ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * (q - 2) ^ 2 ≤ q ^ 2 :=
    calc ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * (q - 2) ^ 2
        = ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2 := h1.symm
      _ ≤ ∑ s, h s ^ 2 := h2
      _ = q ^ 2 := hhP
  have hcard : (Finset.univ.filter (fun s => f s ≠ 0)).card ≤ 1 := by
    by_contra hn
    have hn2 : 2 ≤ (Finset.univ.filter (fun s => f s ≠ 0)).card := by omega
    have hn2' : (2 : ℝ) ≤ ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) := by
      exact_mod_cast hn2
    have h3 : 2 * (q - 2) ^ 2 ≤ ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * (q - 2) ^ 2 :=
      mul_le_mul_of_nonneg_right hn2' (sq_nonneg _)
    nlinarith [mul_le_mul_of_nonneg_left hq (show (0 : ℝ) ≤ q by linarith)]
  have hex : ∃ s0, f s0 ≠ 0 := by
    by_contra hno
    push Not at hno
    have h0 : ∑ s, f s ^ 2 = 0 :=
      Finset.sum_eq_zero (fun s _ => by simp [hno s])
    nlinarith [mul_le_mul_of_nonneg_left hq (show (0 : ℝ) ≤ q by linarith)]
  obtain ⟨s0, hs0⟩ := hex
  refine ⟨s0, ?_⟩
  have hother : ∀ s, s ≠ s0 → f s = 0 := by
    intro s hs
    by_contra hfs
    exact hs (Finset.card_le_one.mp hcard s
      (Finset.mem_filter.mpr ⟨Finset.mem_univ s, hfs⟩) s0
      (Finset.mem_filter.mpr ⟨Finset.mem_univ s0, hs0⟩))
  have hsingle : ∑ s, f s ^ 2 = f s0 ^ 2 :=
    Finset.sum_eq_single s0 (fun s _ hs => by simp [hother s hs])
      (fun hn => absurd (Finset.mem_univ s0) hn)
  rw [← hsingle]
  exact hf

/-! ## Proposition 4.17: the bound `I(L) ≤ q²(q-1)/4` and the case of equality -/

omit [AddCommGroup G] in
/-- The ordered intercalates of `L`: quadruples `(u, u', v, v')` with `u ≠ u'`,
`v ≠ v'`, `L u v = L u' v'` and `L u v' = L u' v`.  Each intercalate is counted
four times (the two rows and the two columns may be exchanged), so this set has
`4 I(L)` elements. -/
abbrev orderedIntercalates [Fintype G] [DecidableEq G] (L : G → G → G) :
    Finset (G × G × G × G) :=
  Finset.univ.filter (fun t =>
    t.1 ≠ t.2.1 ∧ t.2.2.1 ≠ t.2.2.2 ∧
      L t.1 t.2.2.1 = L t.2.1 t.2.2.2 ∧ L t.1 t.2.2.2 = L t.2.1 t.2.2.1)

omit [AddCommGroup G] in
/-- **Proposition 4.17 (the bound).**  `4 I(L) ≤ q (q-1) q`, that is
`I(L) ≤ q² (q-1)/4`.  The map `(u, u', v, v') ↦ (u, u', v)` is injective on
ordered intercalates by `intercalate_unique_column`, and its image lies in the
set of triples with `u ≠ u'`, which has `(q² - q) q` elements. -/
theorem ordered_intercalates_le [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) :
    (orderedIntercalates L).card
      ≤ (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G := by
  have hmap : ∀ t ∈ orderedIntercalates L,
      ((t.1, t.2.1), t.2.2.1)
        ∈ ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) := by
    intro t ht
    have h := (Finset.mem_filter.mp ht).2
    exact Finset.mem_product.mpr
      ⟨Finset.mem_offDiag.mpr ⟨Finset.mem_univ _, Finset.mem_univ _, h.1⟩,
        Finset.mem_univ _⟩
  have hinj : Set.InjOn (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      (orderedIntercalates L) := by
    intro t ht t' ht' heq
    have h := (Finset.mem_filter.mp (Finset.mem_coe.mp ht)).2
    have h' := (Finset.mem_filter.mp (Finset.mem_coe.mp ht')).2
    have e1 : t.1 = t'.1 := congrArg (fun p : (G × G) × G => p.1.1) heq
    have e2 : t.2.1 = t'.2.1 := congrArg (fun p : (G × G) × G => p.1.2) heq
    have e3 : t.2.2.1 = t'.2.2.1 := congrArg (fun p : (G × G) × G => p.2) heq
    have e4 : t.2.2.2 = t'.2.2.2 := by
      apply intercalate_unique_column L hrow t.1 t.2.1 t.2.2.1 t.2.2.2 t'.2.2.2
        h.2.2.2
      rw [e1, e2, e3]
      exact h'.2.2.2
    exact Prod.ext e1 (Prod.ext e2 (Prod.ext e3 e4))
  have hle := Finset.card_le_card_of_injOn _ hmap hinj
  rw [Finset.card_product, Finset.offDiag_card, Finset.card_univ] at hle
  exact hle

omit [AddCommGroup G] in
/-- **Proposition 4.17 (equality, first step).**  Equality in the bound means
that every pair of distinct rows `u, u'` and every column `v` lie in an
intercalate.  For a square normalised so that `e` is a left identity, this
forces every left translation and every product of two left translations to be
an involution. -/
theorem involutions_of_intercalates (L : G → G → G) (e : G)
    (heL : ∀ v, L e v = v)
    (H : ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v') :
    (∀ u v, L u (L u v) = v) ∧ (∀ u w v, L u (L w (L u (L w v))) = v) := by
  have hinv : ∀ u v, L u (L u v) = v := by
    intro u v
    by_cases hu : u = e
    · rw [hu, heL, heL]
    · obtain ⟨v', h1, h2⟩ := H e u v (Ne.symm hu)
      rw [heL] at h1 h2
      rw [← h1]
      exact h2.symm
  refine ⟨hinv, ?_⟩
  intro u w v
  by_cases huw : u = w
  · rw [huw, hinv w, hinv w]
  · obtain ⟨x', h1, h2⟩ := H u w v huw
    have e1 : x' = L u (L w v) := by rw [← h1, hinv u]
    have e2 : v = L u (L w x') := by rw [← h2, hinv u]
    rw [← e1]
    exact e2.symm

omit [AddCommGroup G] in
/-- **Proposition 4.17 (equality).**  Let `L` be a Latin square normalised so
that `e` is a two-sided identity.  If every pair of distinct rows and every
column lie in an intercalate, i.e. if `I(L) = q²(q-1)/4`, then `(G, L)` is an
elementary abelian 2-group: `L` is associative and commutative, and
`L u u = e`.  So `q = 2^m` and `L` is the addition table of `F_2^m`. -/
theorem prop417_equality (L : G → G → G) (e : G) (hLe : ∀ u, L u e = u)
    (heL : ∀ v, L e v = v)
    (H : ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v') :
    (∀ u w v, L u (L w v) = L (L u w) v) ∧ (∀ u w, L u w = L w u) ∧
      (∀ u, L u u = e) :=
  prop417_elementary_abelian L e hLe (involutions_of_intercalates L e heL H).1
    (involutions_of_intercalates L e heL H).2

/-- Conversely the dyadic table satisfies the hypothesis of `prop417_equality`:
every pair of rows `u ≠ u'` and every column `v` lie in the intercalate with
second column `v' = v + (u + u')` (Corollary 4.16). -/
theorem dyadic_every_triple (hG : ∀ x : G, x + x = 0) (u u' v : G) :
    ∃ v', u + v' = u' + v ∧ u + v = u' + v' := by
  refine ⟨v + (u + u'), ?_, ?_⟩
  · rw [show u + (v + (u + u')) = u' + v + (u + u) by abel, hG u, add_zero]
  · rw [show u' + (v + (u + u')) = u + v + (u' + u') by abel, hG u', add_zero]

/-! ## Theorem 4.31: remaining arithmetic of the case analysis -/

/-- Case "exactly one character": `|T| ≤ (q-2)²` gives `wt(F) ≥ 2q - 2`
(and the parity criterion `hull_parity_criterion` excludes equality). -/
theorem hull_case_one (q T wt : ℝ) (hT : T ≤ (q - 2) ^ 2)
    (hw : 2 * wt = q ^ 2 - T) : 2 * q - 2 ≤ wt := by
  nlinarith [hT, hw]

/-- Case "no character, all three with one defect, `ε = -1`":
`T = -(q² - 6q + 12 - 8δ)` gives `wt(F) ≥ q² - 3q + 2 ≥ 3q - 6` for `q ≥ 4`. -/
theorem hull_case_minus (q : ℝ) (hq : 4 ≤ q) : 3 * q - 6 ≤ q ^ 2 - 3 * q + 2 := by
  nlinarith [mul_nonneg (show (0 : ℝ) ≤ q - 2 by linarith)
    (show (0 : ℝ) ≤ q - 4 by linarith)]

/-! ## Proposition 4.17: from the number of intercalates to the group structure -/

omit [AddCommGroup G] in
/-- **Proposition 4.17 (equality, counting step).**  If the number of ordered
intercalates attains the bound `(q² - q) q` of `ordered_intercalates_le`, then
the injection `(u, u', v, v') ↦ (u, u', v)` is onto, i.e. every pair of
distinct rows and every column lie in an intercalate. -/
theorem every_triple_of_card [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcard : (orderedIntercalates L).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G) :
    ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v' := by
  have hmap : ∀ t ∈ orderedIntercalates L,
      ((t.1, t.2.1), t.2.2.1)
        ∈ ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) := by
    intro t ht
    have h := (Finset.mem_filter.mp ht).2
    exact Finset.mem_product.mpr
      ⟨Finset.mem_offDiag.mpr ⟨Finset.mem_univ _, Finset.mem_univ _, h.1⟩,
        Finset.mem_univ _⟩
  have hinj : Set.InjOn (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      (orderedIntercalates L) := by
    intro t ht t' ht' heq
    have h := (Finset.mem_filter.mp (Finset.mem_coe.mp ht)).2
    have h' := (Finset.mem_filter.mp (Finset.mem_coe.mp ht')).2
    have e1 : t.1 = t'.1 := congrArg (fun p : (G × G) × G => p.1.1) heq
    have e2 : t.2.1 = t'.2.1 := congrArg (fun p : (G × G) × G => p.1.2) heq
    have e3 : t.2.2.1 = t'.2.2.1 := congrArg (fun p : (G × G) × G => p.2) heq
    have e4 : t.2.2.2 = t'.2.2.2 := by
      apply intercalate_unique_column L hrow t.1 t.2.1 t.2.2.1 t.2.2.2 t'.2.2.2
        h.2.2.2
      rw [e1, e2, e3]
      exact h'.2.2.2
    exact Prod.ext e1 (Prod.ext e2 (Prod.ext e3 e4))
  have himg : ((orderedIntercalates L).image
      (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))).card
      = (orderedIntercalates L).card := Finset.card_image_of_injOn hinj
  have hsub : (orderedIntercalates L).image (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      ⊆ ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) := by
    intro p hp
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hp
    exact hmap t ht
  have hT : ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)).card
      = (orderedIntercalates L).card := by
    rw [hcard, Finset.card_product, Finset.offDiag_card, Finset.card_univ]
  have himage : (orderedIntercalates L).image (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      = ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) :=
    Finset.eq_of_subset_of_card_le hsub (hT.trans himg.symm).le
  intro u u' v huu
  have hmem : ((u, u'), v) ∈ (orderedIntercalates L).image
      (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1)) := by
    rw [himage]
    exact Finset.mem_product.mpr
      ⟨Finset.mem_offDiag.mpr ⟨Finset.mem_univ _, Finset.mem_univ _, huu⟩,
        Finset.mem_univ _⟩
  obtain ⟨t, ht, hte⟩ := Finset.mem_image.mp hmem
  have h := (Finset.mem_filter.mp ht).2
  have e1 : t.1 = u := congrArg (fun p : (G × G) × G => p.1.1) hte
  have e2 : t.2.1 = u' := congrArg (fun p : (G × G) × G => p.1.2) hte
  have e3 : t.2.2.1 = v := congrArg (fun p : (G × G) × G => p.2) hte
  refine ⟨t.2.2.2, ?_, ?_⟩
  · rw [← e1, ← e2, ← e3]
    exact h.2.2.2
  · rw [← e1, ← e2, ← e3]
    exact h.2.2.1

omit [AddCommGroup G] in
/-- **Proposition 4.17 (complete).**  Let `L` be a Latin square of order `q`
normalised so that `e` is a two-sided identity.  If `4 I(L) = (q² - q) q`, i.e.
`I(L) = q² (q-1)/4`, then `(G, L)` is an elementary abelian 2-group. -/
theorem prop417_of_card [Fintype G] [DecidableEq G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcard : (orderedIntercalates L).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G) :
    (∀ u w v, L u (L w v) = L (L u w) v) ∧ (∀ u w, L u w = L w u) ∧
      (∀ u, L u u = e) :=
  prop417_equality L e hLe heL (every_triple_of_card L hrow hcard)

/-! ## Theorem 4.24, Step 3: from Walsh coefficients back to the functions -/

/-- A `±1` function whose correlation with a `±1` function `χ` is the full
`|S|` equals `χ` (Lemma 4.25 (iv), applied to `f χ`). -/
theorem pm_eq_character {S : Type*} [Fintype S] (f χ : S → ℤ)
    (hf : ∀ s, f s = 1 ∨ f s = -1) (hχ : ∀ s, χ s = 1 ∨ χ s = -1)
    (h : ∑ s, f s * χ s = (Fintype.card S : ℤ)) : ∀ s, f s = χ s := by
  have hε : ∀ s, f s * χ s = 1 ∨ f s * χ s = -1 := by
    intro s
    rcases hf s with a | a <;> rcases hχ s with b | b <;> rw [a, b] <;> norm_num
  have h1 := pm_sum_eq_card (fun s => f s * χ s) hε h
  intro s
  have h2 : f s * χ s = 1 := h1 s
  have hsq : χ s * χ s = 1 := by
    rcases hχ s with b | b <;> rw [b] <;> norm_num
  linear_combination χ s * h2 - f s * hsq

/-- A `±1` function whose correlation with a `±1` function `χ` is `|S| - 2`
agrees with `χ` except at exactly one point `t`, where it equals `-χ`. -/
theorem pm_one_defect_character {S : Type*} [Fintype S] (g χ : S → ℤ)
    (hg : ∀ s, g s = 1 ∨ g s = -1) (hχ : ∀ s, χ s = 1 ∨ χ s = -1)
    (h : ∑ s, g s * χ s = (Fintype.card S : ℤ) - 2) :
    ∃ t, g t = -χ t ∧ ∀ s, s ≠ t → g s = χ s := by
  have hε : ∀ s, g s * χ s = 1 ∨ g s * χ s = -1 := by
    intro s
    rcases hg s with a | a <;> rcases hχ s with b | b <;> rw [a, b] <;> norm_num
  have hsq : ∀ s, χ s * χ s = 1 := by
    intro s
    rcases hχ s with b | b <;> rw [b] <;> norm_num
  obtain ⟨t, ht, hrest⟩ := pm_sum_one_defect (fun s => g s * χ s) hε h
  refine ⟨t, ?_, ?_⟩
  · have h2 : g t * χ t = -1 := ht
    linear_combination χ t * h2 - g t * hsq t
  · intro s hs
    have h2 : g s * χ s = 1 := hrest s hs
    linear_combination χ s * h2 - g s * hsq s

/-- Reading off the word from its sign function: if `1 - 2F = ε · (±1)`, with
`-1` exactly on a set `c`, then `F` is the indicator of `c` when `ε = 1` and
of its complement when `ε = -1`.  Together with `diagonal_of_defect`,
`row_of_defect` and `column_of_defect` this says that the word of Step 3 is a
line or the complement of a line; the complement has weight `q² - q > q`. -/
theorem indicator_of_sign (F ε : ℤ) (c : Prop) [Decidable c]
    (h : 1 - 2 * F = ε * (if c then -1 else 1)) :
    (ε = 1 → F = if c then 1 else 0) ∧ (ε = -1 → F = if c then 0 else 1) := by
  by_cases hc : c
  · have e1 : (if c then (-1 : ℤ) else 1) = -1 := by simp [hc]
    have e2 : (if c then (1 : ℤ) else 0) = 1 := by simp [hc]
    have e3 : (if c then (0 : ℤ) else 1) = 0 := by simp [hc]
    rw [e1] at h
    rw [e2, e3]
    constructor
    · intro hε
      rw [hε] at h
      omega
    · intro hε
      rw [hε] at h
      omega
  · have e1 : (if c then (-1 : ℤ) else 1) = 1 := by simp [hc]
    have e2 : (if c then (1 : ℤ) else 0) = 0 := by simp [hc]
    have e3 : (if c then (0 : ℤ) else 1) = 1 := by simp [hc]
    rw [e1] at h
    rw [e2, e3]
    constructor
    · intro hε
      rw [hε] at h
      omega
    · intro hε
      rw [hε] at h
      omega

/-- The complement of a line is not a minimum-weight word: `q² - q > q` for
`q ≥ 3`. -/
theorem line_complement_heavier (q : ℤ) (hq : 3 ≤ q) : q < q ^ 2 - q := by
  nlinarith [hq]

/-! ## Theorem 4.24, Step 3, assembled

The pieces of Step 3 are put together over `ℤ`: if `f = ε χ_{s0}` is `±` a
character and `T = q (q - 2)` (i.e. `wt(F) = q`), then one of `g, h` is `±`
the same character and the other one is `±` this character with exactly one
sign reversed. -/

/-- `x² = q²` with `q ≥ 0` gives `|x| = q`. -/
theorem abs_eq_of_sq_eq (x q : ℤ) (hq : 0 ≤ q) (h : x ^ 2 = q ^ 2) : |x| = q := by
  have hfac : (x - q) * (x + q) = 0 := by linear_combination h
  rcases mul_eq_zero.mp hfac with h1 | h1
  · exact (abs_eq hq).mpr (Or.inl (by linarith))
  · exact (abs_eq hq).mpr (Or.inr (by linarith))

/-- **Lemma 4.25 (iv), with signs.**  If `|f̂(s)| = q` then `f = ± χ_s`. -/
theorem pm_abs_character {S : Type*} [Fintype S] (g χ : S → ℤ)
    (hg : ∀ s, g s = 1 ∨ g s = -1) (hχ : ∀ s, χ s = 1 ∨ χ s = -1)
    (h : |∑ s, g s * χ s| = (Fintype.card S : ℤ)) :
    ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s, g s = ε * χ s := by
  rcases (abs_eq (by omega : (0 : ℤ) ≤ (Fintype.card S : ℤ))).mp h with h1 | h1
  · refine ⟨1, Or.inl rfl, fun s => ?_⟩
    have h3 : g s = χ s := pm_eq_character g χ hg hχ h1 s
    linarith
  · have hneg : ∀ s, -g s = 1 ∨ -g s = -1 := by
      intro s
      rcases hg s with a | a <;> rw [a] <;> norm_num
    have e : ∑ s, -g s * χ s = -∑ s, g s * χ s := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl (fun s _ => by ring)
    have hs : ∑ s, -g s * χ s = (Fintype.card S : ℤ) := by
      rw [e, h1, neg_neg]
    refine ⟨-1, Or.inr rfl, fun s => ?_⟩
    have h3 : -g s = χ s := pm_eq_character (fun s => -g s) χ hneg hχ hs s
    linarith

/-- The same from `f̂(s)² = q²`, the form delivered by `walsh_step3_character`. -/
theorem character_of_sq {S : Type*} [Fintype S] (f χ : S → ℤ)
    (hf : ∀ s, f s = 1 ∨ f s = -1) (hχ : ∀ s, χ s = 1 ∨ χ s = -1)
    (h : (∑ s, f s * χ s) ^ 2 = (Fintype.card S : ℤ) ^ 2) :
    ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧ ∀ s, f s = ε * χ s :=
  pm_abs_character f χ hf hχ
    (abs_eq_of_sq_eq _ _ (by omega : (0 : ℤ) ≤ (Fintype.card S : ℤ)) h)

/-- **Theorem 4.24, Step 3, with signs.**  If `|ĥ(s)| = q - 2` then `h` is
`± χ_s` with the sign reversed at exactly one point `t`. -/
theorem pm_abs_one_defect {S : Type*} [Fintype S] [DecidableEq S] (g χ : S → ℤ)
    (hg : ∀ s, g s = 1 ∨ g s = -1) (hχ : ∀ s, χ s = 1 ∨ χ s = -1)
    (hc : (2 : ℤ) ≤ (Fintype.card S : ℤ))
    (h : |∑ s, g s * χ s| = (Fintype.card S : ℤ) - 2) :
    ∃ ε : ℤ, ∃ t : S, (ε = 1 ∨ ε = -1) ∧
      ∀ s, g s = if s = t then -(ε * χ s) else ε * χ s := by
  rcases (abs_eq (by omega : (0 : ℤ) ≤ (Fintype.card S : ℤ) - 2)).mp h with h1 | h1
  · obtain ⟨t, ht, hrest⟩ := pm_one_defect_character g χ hg hχ h1
    refine ⟨1, t, Or.inl rfl, fun s => ?_⟩
    by_cases c : s = t
    · have e1 : (if s = t then -(1 * χ s) else 1 * χ s) = -(1 * χ s) := by
        simp [c]
      have h3 : g s = -χ s := by
        rw [c]
        exact ht
      rw [e1]
      linarith
    · have e1 : (if s = t then -(1 * χ s) else 1 * χ s) = 1 * χ s := by
        simp [c]
      have h3 : g s = χ s := hrest s c
      rw [e1]
      linarith
  · have hneg : ∀ s, -g s = 1 ∨ -g s = -1 := by
      intro s
      rcases hg s with a | a <;> rw [a] <;> norm_num
    have e : ∑ s, -g s * χ s = -∑ s, g s * χ s := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl (fun s _ => by ring)
    have hs : ∑ s, -g s * χ s = (Fintype.card S : ℤ) - 2 := by
      rw [e, h1, neg_neg]
    obtain ⟨t, ht, hrest⟩ := pm_one_defect_character (fun s => -g s) χ hneg hχ hs
    refine ⟨-1, t, Or.inr rfl, fun s => ?_⟩
    by_cases c : s = t
    · have e1 : (if s = t then -(-1 * χ s) else -1 * χ s) = -(-1 * χ s) := by
        simp [c]
      have h3 : -g t = -χ t := ht
      have h4 : g s = χ s := by
        rw [c]
        linarith
      rw [e1]
      linarith
    · have e1 : (if s = t then -(-1 * χ s) else -1 * χ s) = -1 * χ s := by
        simp [c]
      have h3 : -g s = χ s := hrest s c
      rw [e1]
      linarith

/-- **Theorem 4.24, Step 3 (assembled).**  Let `χ` be a `±1`-valued character
table of `G`, `q = |G| ≥ 3`, let `f = ε χ_{s0}` be `±` a character and let
`g, h` be `±1`-valued.  If `T = ∑ f(u) g(v) h(u+v) = q (q - 2)`, i.e. the word
has weight `q`, then either `g = ± χ_{s0}` and `h` is `± χ_{s0}` with one sign
reversed at a point `t` (the word is the dyadic diagonal `D_t`, by
`diagonal_of_defect`), or `h = ± χ_{s0}` and `g` is `± χ_{s0}` with one sign
reversed at `t` (the word is the column `C_t`, by `column_of_defect`).  The case
where `g` or `h` is the character is symmetric and gives the rows. -/
theorem step3_of_character [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (3 : ℤ) ≤ (Fintype.card G : ℤ)) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s0 : S)
    (g h : G → ℤ) (hg : ∀ v, g v = 1 ∨ g v = -1) (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hT : ∑ u, ∑ v, (ε * χ s0 u) * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ ε2 ε3 : ℤ, ∃ t : G, (ε2 = 1 ∨ ε2 = -1) ∧ (ε3 = 1 ∨ ε3 = -1) ∧
      (((∀ v, g v = ε2 * χ s0 v) ∧
          ∀ w, h w = if w = t then -(ε3 * χ s0 w) else ε3 * χ s0 w) ∨
        ((∀ v, g v = if v = t then -(ε2 * χ s0 v) else ε2 * χ s0 v) ∧
          ∀ w, h w = ε3 * χ s0 w)) := by
  have hw := walsh_one_character χ (Fintype.card G : ℤ) hmul hcol hrowo ε s0 g h
  have hq0 : (Fintype.card G : ℤ) ≠ 0 := by omega
  have hprod : ε * (∑ v, g v * χ s0 v) * (∑ w, h w * χ s0 w)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) :=
    mul_left_cancel₀ hq0 (by linear_combination (Fintype.card G : ℤ) * hT - hw)
  have hεabs : |ε| = 1 := by
    rcases hε with e | e <;> rw [e] <;> norm_num
  have hpar : ∀ x : ℤ, |x| % 2 = x % 2 := by
    intro x
    rcases abs_cases x with ⟨hx, _⟩ | ⟨hx, _⟩ <;> omega
  have hεg : ∀ v, g v * χ s0 v = 1 ∨ g v * χ s0 v = -1 := by
    intro v
    rcases hg v with a | a <;> rcases hχ s0 v with b | b <;> rw [a, b] <;> norm_num
  have hεh : ∀ w, h w * χ s0 w = 1 ∨ h w * χ s0 w = -1 := by
    intro w
    rcases hh w with a | a <;> rcases hχ s0 w with b | b <;> rw [a, b] <;> norm_num
  have bg : |∑ v, g v * χ s0 v| ≤ (Fintype.card G : ℤ) ∧
      (∑ v, g v * χ s0 v) % 2 = (Fintype.card G : ℤ) % 2 :=
    pm_sum_bound (fun v => g v * χ s0 v) hεg
  have bh : |∑ w, h w * χ s0 w| ≤ (Fintype.card G : ℤ) ∧
      (∑ w, h w * χ s0 w) % 2 = (Fintype.card G : ℤ) % 2 :=
    pm_sum_bound (fun w => h w * χ s0 w) hεh
  have habs : |∑ v, g v * χ s0 v| * |∑ w, h w * χ s0 w|
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
    have e : |ε * (∑ v, g v * χ s0 v) * (∑ w, h w * χ s0 w)|
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
      rw [hprod]
      exact abs_of_nonneg (mul_nonneg (by omega) (by omega))
    rw [abs_mul, abs_mul, hεabs, one_mul] at e
    exact e
  rcases two_factor (Fintype.card G : ℤ) |∑ v, g v * χ s0 v| |∑ w, h w * χ s0 w|
      hq (abs_nonneg _) bg.1 (abs_nonneg _) bh.1 ((hpar _).trans bg.2)
      ((hpar _).trans bh.2) habs with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · obtain ⟨ε2, hε2, hg2⟩ := pm_abs_character g (χ s0) hg (hχ s0) ha
    obtain ⟨ε3, t, hε3, hh3⟩ :=
      pm_abs_one_defect h (χ s0) hh (hχ s0) (by omega) hb
    exact ⟨ε2, ε3, t, hε2, hε3, Or.inl ⟨hg2, hh3⟩⟩
  · obtain ⟨ε2, t, hε2, hg2⟩ :=
      pm_abs_one_defect g (χ s0) hg (hχ s0) (by omega) ha
    obtain ⟨ε3, hε3, hh3⟩ := pm_abs_character h (χ s0) hh (hχ s0) hb
    exact ⟨ε2, ε3, t, hε2, hε3, Or.inr ⟨hg2, hh3⟩⟩

/-! ## Theorem 4.24, Step 3: the word is a line, and the symmetric cases -/

/-- **Theorem 4.24, Step 3 (the word is a line).**  Under the hypotheses of
`step3_of_character` the sign function `(-1)^{F(u,v)} = f(u) g(v) h(u+v)` is,
up to a global sign `δ`, equal to `-1` exactly on a dyadic diagonal `D_t` or
exactly on a column `C_t`.  By `indicator_of_sign`, `F` is such a line or its
complement, and the complement is excluded by `line_complement_heavier`. -/
theorem step3_line_of_character [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (3 : ℤ) ≤ (Fintype.card G : ℤ)) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s0 : S)
    (g h : G → ℤ) (hg : ∀ v, g v = 1 ∨ g v = -1) (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hT : ∑ u, ∑ v, (ε * χ s0 u) * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ δ : ℤ, ∃ t : G, (δ = 1 ∨ δ = -1) ∧
      ((∀ u v, (ε * χ s0 u) * g v * h (u + v)
          = δ * (if u + v = t then -1 else 1)) ∨
        (∀ u v, (ε * χ s0 u) * g v * h (u + v)
          = δ * (if v = t then -1 else 1))) := by
  obtain ⟨ε2, ε3, t, hε2, hε3, hcase⟩ :=
    step3_of_character χ hχ hmul hcol hrowo hq ε hε s0 g h hg hh hT
  have hsq : ∀ u, χ s0 u ^ 2 = 1 := by
    intro u
    rcases hχ s0 u with b | b <;> rw [b] <;> norm_num
  have hδ : ε * ε2 * ε3 = 1 ∨ ε * ε2 * ε3 = -1 := by
    rcases hε with a | a <;> rcases hε2 with b | b <;> rcases hε3 with c | c <;>
      rw [a, b, c] <;> norm_num
  refine ⟨ε * ε2 * ε3, t, hδ, ?_⟩
  rcases hcase with ⟨hg2, hh3⟩ | ⟨hg2, hh3⟩
  · left
    intro u v
    exact diagonal_of_defect (χ s0) (hmul s0) hsq ε ε2 ε3 t
      (fun u => ε * χ s0 u) g h (fun _ => rfl) hg2 hh3 u v
  · right
    intro u v
    exact column_of_defect (χ s0) (hmul s0) hsq ε ε2 ε3 t
      (fun u => ε * χ s0 u) g h (fun _ => rfl) hg2 hh3 u v

/-- **Theorem 4.24, Step 3, when `g` is the character.**  By the symmetry
`(u, v) ↦ (v, u)` of the dyadic table: if `g = ε χ_{s0}` and `T = q (q - 2)`,
then either `f = ± χ_{s0}` and `h` has one reversed sign (a diagonal), or `f`
has one reversed sign and `h = ± χ_{s0}` (a row). -/
theorem step3_of_character_g [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (3 : ℤ) ≤ (Fintype.card G : ℤ)) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s0 : S)
    (f h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hT : ∑ u, ∑ v, f u * (ε * χ s0 v) * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ ε1 ε3 : ℤ, ∃ t : G, (ε1 = 1 ∨ ε1 = -1) ∧ (ε3 = 1 ∨ ε3 = -1) ∧
      (((∀ u, f u = ε1 * χ s0 u) ∧
          ∀ w, h w = if w = t then -(ε3 * χ s0 w) else ε3 * χ s0 w) ∨
        ((∀ u, f u = if u = t then -(ε1 * χ s0 u) else ε1 * χ s0 u) ∧
          ∀ w, h w = ε3 * χ s0 w)) := by
  have hT' : ∑ v, ∑ u, (ε * χ s0 v) * f u * h (v + u)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
    rw [Finset.sum_comm]
    refine Eq.trans (Finset.sum_congr rfl (fun u _ =>
      Finset.sum_congr rfl (fun v _ => ?_))) hT
    rw [add_comm v u]
    ring
  exact step3_of_character χ hχ hmul hcol hrowo hq ε hε s0 f h hf hh hT'

/-- **Theorem 4.24, Step 3, when `h` is the character.**  By the shear
`(u, v) ↦ (u, u + v)` (`shear_label`), which exchanges columns and diagonals:
if `h = ε χ_{s0}` and `T = q (q - 2)`, then either `f = ± χ_{s0}` and `g` has
one reversed sign (a column), or `f` has one reversed sign and `g = ± χ_{s0}`
(a row).  Together with `step3_of_character` and `step3_of_character_g` this
covers the three cases of Step 3: the words of weight `q` are the rows, the
columns and the dyadic diagonals. -/
theorem step3_of_character_h [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (3 : ℤ) ≤ (Fintype.card G : ℤ)) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s0 : S)
    (f g : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hT : ∑ u, ∑ v, f u * g v * (ε * χ s0 (u + v))
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ ε1 ε2 : ℤ, ∃ t : G, (ε1 = 1 ∨ ε1 = -1) ∧ (ε2 = 1 ∨ ε2 = -1) ∧
      (((∀ u, f u = ε1 * χ s0 u) ∧
          ∀ v, g v = if v = t then -(ε2 * χ s0 v) else ε2 * χ s0 v) ∨
        ((∀ u, f u = if u = t then -(ε1 * χ s0 u) else ε1 * χ s0 u) ∧
          ∀ v, g v = ε2 * χ s0 v)) := by
  have hT' : ∑ w, ∑ u, (ε * χ s0 w) * f u * g (w + u)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
    rw [Finset.sum_comm]
    refine Eq.trans (Finset.sum_congr rfl (fun u _ => ?_)) hT
    have e : ∑ w, f u * g (u + w) * (ε * χ s0 (u + (u + w)))
        = ∑ v, f u * g v * (ε * χ s0 (u + v)) :=
      (dyadic_row_bijective u).sum_comp (fun v => f u * g v * (ε * χ s0 (u + v)))
    refine Eq.trans (Finset.sum_congr rfl (fun w _ => ?_)) e
    rw [shear_label hG u w, add_comm w u]
    ring
  exact step3_of_character χ hχ hmul hcol hrowo hq ε hε s0 f g hf hg hT'

/-! ## Theorem 4.24: from weight `q` to a line, in one statement

The real-valued estimate `walsh_step3_character` is transported to `ℤ` and
combined with Parseval, the convolution identity and `step3_line_of_character`.
-/

/-- `walsh_step3_character` for integer-valued Walsh transforms. -/
theorem step3_character_int {S : Type*} [Fintype S] (f g h : S → ℤ) (q : ℤ)
    (hq : 8 ≤ q) (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hhP : ∑ s, h s ^ 2 = q ^ 2) (hh : ∀ s, |h s| ≤ q - 2)
    (heq : ∑ s, f s * g s * h s = (q - 2) * q ^ 2) :
    ∃ s0, f s0 ^ 2 = q ^ 2 := by
  have hq' : (8 : ℝ) ≤ (q : ℝ) := by exact_mod_cast hq
  have hf' : ∑ s, (f s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hf
  have hg' : ∑ s, (g s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hg
  have hhP' : ∑ s, (h s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hhP
  have hh' : ∀ s, |(h s : ℝ)| ≤ (q : ℝ) - 2 := by
    intro s
    exact_mod_cast hh s
  have heq' : ∑ s, (f s : ℝ) * (g s : ℝ) * (h s : ℝ) = ((q : ℝ) - 2) * (q : ℝ) ^ 2 := by
    exact_mod_cast heq
  obtain ⟨s0, hs0⟩ := walsh_step3_character (fun s => (f s : ℝ)) (fun s => (g s : ℝ))
    (fun s => (h s : ℝ)) (q : ℝ) hq' hf' hg' hhP' hh' heq'
  have hs0' : (f s0 : ℝ) ^ 2 = (q : ℝ) ^ 2 := hs0
  exact ⟨s0, by exact_mod_cast hs0'⟩

/-- **Theorem 4.24, Steps 1 and 3 (a character appears).**  Let `χ` be a
`±1`-valued character table of `G`, `q = |G| ≥ 8`, and let `f, g, h` be the
`±1` encodings of `A, B, C`.  Suppose `h` is not `±` a character
(`|ĥ(s)| ≤ q - 2` for all `s`) and `T = q (q - 2)`, i.e. `wt(F) = q`.  Then
`f = ± χ_{s0}` for some `s0`. -/
theorem thm424_character [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hhn : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ ε : ℤ, ∃ s0 : S, (ε = 1 ∨ ε = -1) ∧ ∀ u, f u = ε * χ s0 u := by
  have par : ∀ k : G → ℤ, (∀ u, k u = 1 ∨ k u = -1) →
      ∑ s, (∑ u, k u * χ s u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := by
    intro k hk
    have e : ∑ u, k u ^ 2 = ∑ _u : G, (1 : ℤ) :=
      Finset.sum_congr rfl (fun u _ => by
        rcases hk u with a | a <;> rw [a] <;> norm_num)
    rw [walsh_parseval χ (Fintype.card G : ℤ) hcol k, e]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    ring
  have htr := walsh_triple χ (Fintype.card G : ℤ) hmul hcol f g h
  have heq : ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      = ((Fintype.card G : ℤ) - 2) * (Fintype.card G : ℤ) ^ 2 := by
    rw [htr, hT]
    ring
  obtain ⟨s0, hs0⟩ := step3_character_int (fun s => ∑ u, f u * χ s u)
    (fun s => ∑ v, g v * χ s v) (fun s => ∑ w, h w * χ s w) (Fintype.card G : ℤ)
    hq (par f hf) (par g hg) (par h hh) hhn heq
  have hs0' : (∑ u, f u * χ s0 u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := hs0
  obtain ⟨ε, hε, hfe⟩ := character_of_sq f (χ s0) hf (hχ s0) hs0'
  exact ⟨ε, s0, hε, hfe⟩

/-- **Theorem 4.24 (the words of weight `q` are lines).**  Under the hypotheses
of `thm424_character`, the sign function `(-1)^{F(u,v)} = f(u) g(v) h(u+v)` of
a word of weight `q` equals, up to a global sign `δ`, `-1` exactly on a dyadic
diagonal `D_t` or exactly on a column `C_t`.  Hence (`indicator_of_sign`,
`line_complement_heavier`) `F` is a line.  The hypothesis that `h` is not a
character is no restriction: if `f` or `g` is not a character one applies the
symmetries behind `step3_of_character_g` and `step3_of_character_h`, and if
all three are characters the weight is `0`, `q²` or `q²/2`
(`walsh_three_characters`, `step2_weight`). -/
theorem thm424_line [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hhn : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ δ : ℤ, ∃ t : G, (δ = 1 ∨ δ = -1) ∧
      ((∀ u v, f u * g v * h (u + v) = δ * (if u + v = t then -1 else 1)) ∨
        (∀ u v, f u * g v * h (u + v) = δ * (if v = t then -1 else 1))) := by
  obtain ⟨ε, s0, hε, hfe⟩ :=
    thm424_character χ hχ hmul hcol hq f g h hf hg hh hhn hT
  have hT' : ∑ u, ∑ v, (ε * χ s0 u) * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
    refine Eq.trans (Finset.sum_congr rfl (fun u _ =>
      Finset.sum_congr rfl (fun v _ => ?_))) hT
    rw [hfe u]
  obtain ⟨δ, t, hδ, hc⟩ := step3_line_of_character χ hχ hmul hcol hrowo
    (by omega) ε hε s0 g h hg hh hT'
  refine ⟨δ, t, hδ, ?_⟩
  rcases hc with hc | hc
  · left
    intro u v
    rw [hfe u]
    exact hc u v
  · right
    intro u v
    rw [hfe u]
    exact hc u v

/-! ## Theorem 4.24: the classification of the words of weight `q`

The assumption "`h` is not a character" of `thm424_line` is removed: if `h` is
`±` a character, `step3_of_character_h` applies.  The words of weight `q` are
the rows, the columns and the dyadic diagonals. -/

/-- **Theorem 4.24 (classification).**  Let `G` be an elementary abelian
2-group of order `q ≥ 8` with a `±1`-valued character table `χ`, and let
`f, g, h` be the `±1` encodings of `A, B, C`.  If `T = q (q - 2)`, i.e. the
word `F(u,v) = A(u) + B(v) + C(u+v)` has weight `q`, then its sign function
`f(u) g(v) h(u+v)` equals, up to a global sign `δ`, `-1` exactly on a dyadic
diagonal `D_t`, or exactly on a column `C_t`, or exactly on a row `R_t`. -/
theorem thm424_classification [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2)) :
    ∃ δ : ℤ, ∃ t : G, (δ = 1 ∨ δ = -1) ∧
      ((∀ u v, f u * g v * h (u + v) = δ * (if u + v = t then -1 else 1)) ∨
        (∀ u v, f u * g v * h (u + v) = δ * (if v = t then -1 else 1)) ∨
        (∀ u v, f u * g v * h (u + v) = δ * (if u = t then -1 else 1))) := by
  have hεh : ∀ s w, h w * χ s w = 1 ∨ h w * χ s w = -1 := by
    intro s w
    rcases hh w with a | a <;> rcases hχ s w with b | b <;> rw [a, b] <;> norm_num
  have hpar : ∀ x : ℤ, |x| % 2 = x % 2 := by
    intro x
    rcases abs_cases x with ⟨hx, _⟩ | ⟨hx, _⟩ <;> omega
  by_cases hc : ∃ s0, |∑ w, h w * χ s0 w| = (Fintype.card G : ℤ)
  · obtain ⟨s0, hs0⟩ := hc
    obtain ⟨ε, hε, hhe⟩ := pm_abs_character h (χ s0) hh (hχ s0) hs0
    have hT' : ∑ u, ∑ v, f u * g v * (ε * χ s0 (u + v))
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
      refine Eq.trans (Finset.sum_congr rfl (fun u _ =>
        Finset.sum_congr rfl (fun v _ => ?_))) hT
      rw [hhe (u + v)]
    obtain ⟨ε1, ε2, t, hε1, hε2, hcase⟩ := step3_of_character_h hG χ hχ hmul hcol
      hrowo (by omega) ε hε s0 f g hf hg hT'
    have hsq : ∀ u, χ s0 u ^ 2 = 1 := by
      intro u
      rcases hχ s0 u with b | b <;> rw [b] <;> norm_num
    have hδ : ε1 * ε2 * ε = 1 ∨ ε1 * ε2 * ε = -1 := by
      rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hε with c | c <;>
        rw [a, b, c] <;> norm_num
    refine ⟨ε1 * ε2 * ε, t, hδ, ?_⟩
    rcases hcase with ⟨hf1, hg2⟩ | ⟨hf1, hg2⟩
    · right
      left
      intro u v
      exact column_of_defect (χ s0) (hmul s0) hsq ε1 ε2 ε t f g h hf1 hg2 hhe u v
    · right
      right
      intro u v
      exact row_of_defect (χ s0) (hmul s0) hsq ε1 ε2 ε t f g h hf1 hg2 hhe u v
  · have hhn : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 2 := by
      intro s
      have b : |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) ∧
          (∑ w, h w * χ s w) % 2 = (Fintype.card G : ℤ) % 2 :=
        pm_sum_bound (fun w => h w * χ s w) (hεh s)
      have hp := hpar (∑ w, h w * χ s w)
      by_contra hlt
      exact hc ⟨s, by omega⟩
    obtain ⟨δ, t, hδ, hline⟩ :=
      thm424_line χ hχ hmul hcol hrowo hq f g h hf hg hh hhn hT
    refine ⟨δ, t, hδ, ?_⟩
    rcases hline with h1 | h1
    · left
      exact h1
    · right
      left
      exact h1

/-! ## The character table of `Z/2` is `±1`-valued -/

theorem zmod2Char_pm : ∀ s u : ZMod 2, zmod2Char s u = 1 ∨ zmod2Char s u = -1 := by
  decide

/-! ## The character table of `F_2^m` for every `m`

The Walsh functions `χ_s(u) = (-1)^{⟨s,u⟩} = ∏_i (-1)^{s_i u_i}` on
`F_2^m = (Fin m → ZMod 2)` form a `±1`-valued character table with `q = 2^m`.
This discharges the only hypothesis of `thm424_classification`, for every `m`.
-/

/-- A product of signs is a sign. -/
theorem prod_pm {ι : Type*} (t : Finset ι) (a : ι → ℤ)
    (h : ∀ i, a i = 1 ∨ a i = -1) :
    ∏ i ∈ t, a i = 1 ∨ ∏ i ∈ t, a i = -1 := by
  have hsq : (∏ i ∈ t, a i) ^ 2 = 1 := by
    rw [← Finset.prod_pow]
    exact Finset.prod_eq_one (fun i _ => by
      rcases h i with e | e <;> rw [e] <;> norm_num)
  have hfac : (∏ i ∈ t, a i - 1) * (∏ i ∈ t, a i + 1) = 0 := by
    linear_combination hsq
  rcases mul_eq_zero.mp hfac with h1 | h1
  · left
    linarith
  · right
    linarith

theorem zmod2Char_symm : ∀ s u : ZMod 2, zmod2Char s u = zmod2Char u s := by
  decide

/-- The Walsh functions of `F_2^m`: `χ_s(u) = ∏_i (-1)^{s_i u_i}`. -/
def piChar (m : ℕ) (s u : Fin m → ZMod 2) : ℤ := ∏ i, zmod2Char (s i) (u i)

theorem piChar_pm (m : ℕ) (s u : Fin m → ZMod 2) :
    piChar m s u = 1 ∨ piChar m s u = -1 := by
  unfold piChar
  exact prod_pm Finset.univ (fun i => zmod2Char (s i) (u i))
    (fun i => zmod2Char_pm (s i) (u i))

theorem piChar_symm (m : ℕ) (s u : Fin m → ZMod 2) : piChar m s u = piChar m u s := by
  unfold piChar
  exact Finset.prod_congr rfl (fun i _ => zmod2Char_symm (s i) (u i))

theorem piChar_mul (m : ℕ) (s u v : Fin m → ZMod 2) :
    piChar m s (u + v) = piChar m s u * piChar m s v := by
  unfold piChar
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl (fun i _ => zmod2Char_mul (s i) (u i) (v i))

/-- Column orthogonality for `F_2^m`.  (If the `rw` in `e2` fails in your
Mathlib version, replace that proof by `exact (Fintype.prod_sum _).symm`.) -/
theorem piChar_col (m : ℕ) (u v : Fin m → ZMod 2) :
    ∑ s, piChar m s u * piChar m s v = if u = v then (2 : ℤ) ^ m else 0 := by
  have e : ∀ s : Fin m → ZMod 2, piChar m s u * piChar m s v
      = ∏ i, zmod2Char (s i) (u i) * zmod2Char (s i) (v i) := by
    intro s
    unfold piChar
    rw [Finset.prod_mul_distrib]
  have e2 : ∑ s : Fin m → ZMod 2, ∏ i, zmod2Char (s i) (u i) * zmod2Char (s i) (v i)
      = ∏ i : Fin m, ∑ x : ZMod 2, zmod2Char x (u i) * zmod2Char x (v i) := by
    rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
  have e3 : ∏ i : Fin m, ∑ x : ZMod 2, zmod2Char x (u i) * zmod2Char x (v i)
      = ∏ i : Fin m, (if u i = v i then (2 : ℤ) else 0) :=
    Finset.prod_congr rfl (fun i _ => zmod2Char_col (u i) (v i))
  have e5 : ∏ i : Fin m, (if u i = v i then (2 : ℤ) else 0)
      = if u = v then (2 : ℤ) ^ m else 0 := by
    by_cases huv : u = v
    · subst huv
      simp
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp huv
      have e4 : (if u = v then (2 : ℤ) ^ m else 0) = 0 := by simp [huv]
      rw [e4]
      exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])
  calc ∑ s, piChar m s u * piChar m s v
      = ∑ s : Fin m → ZMod 2, ∏ i, zmod2Char (s i) (u i) * zmod2Char (s i) (v i) :=
        Finset.sum_congr rfl (fun s _ => e s)
    _ = ∏ i : Fin m, ∑ x : ZMod 2, zmod2Char x (u i) * zmod2Char x (v i) := e2
    _ = ∏ i : Fin m, (if u i = v i then (2 : ℤ) else 0) := e3
    _ = if u = v then (2 : ℤ) ^ m else 0 := e5

/-- Row orthogonality for `F_2^m`, from the symmetry `χ_s(u) = χ_u(s)`. -/
theorem piChar_row (m : ℕ) (s s' : Fin m → ZMod 2) :
    ∑ u, piChar m s u * piChar m s' u = if s = s' then (2 : ℤ) ^ m else 0 := by
  rw [← piChar_col m s s']
  exact Finset.sum_congr rfl (fun u _ => by
    rw [piChar_symm m s u, piChar_symm m s' u])

/-- `|F_2^m| = 2^m`. -/
theorem pi_card (m : ℕ) : Fintype.card (Fin m → ZMod 2) = 2 ^ m := by
  simp [ZMod.card]

/-- `F_2^m` is an elementary abelian 2-group. -/
theorem pi_add_self (m : ℕ) (x : Fin m → ZMod 2) : x + x = 0 := by
  have h : ∀ a : ZMod 2, a + a = 0 := by decide
  exact funext (fun i => h (x i))

/-- **Theorem 4.24, for every `m ≥ 3`, with no hypothesis.**  Let `q = 2^m`
and let `f, g, h` be the `±1` encodings of `A, B, C : F_2^m → F_2`.  If the
word `F(u,v) = A(u) + B(v) + C(u+v)` of `C_RCD(m)^⊥` has weight `q`, i.e.
`T = q² - 2q = q (q - 2)`, then its sign function is, up to a global sign,
`-1` exactly on a dyadic diagonal, a column or a row.  So the words of weight
`q` are the `3q` lines. -/
theorem dyadic_weight_q (m : ℕ) (hm : 3 ≤ m) (f g h : (Fin m → ZMod 2) → ℤ)
    (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v) = (2 : ℤ) ^ m * ((2 : ℤ) ^ m - 2)) :
    ∃ δ : ℤ, ∃ t : Fin m → ZMod 2, (δ = 1 ∨ δ = -1) ∧
      ((∀ u v, f u * g v * h (u + v) = δ * (if u + v = t then -1 else 1)) ∨
        (∀ u v, f u * g v * h (u + v) = δ * (if v = t then -1 else 1)) ∨
        (∀ u v, f u * g v * h (u + v) = δ * (if u = t then -1 else 1))) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h8 : (8 : ℤ) ≤ (2 : ℤ) ^ m :=
    calc (8 : ℤ) = (2 : ℤ) ^ 3 := by norm_num
      _ ≤ (2 : ℤ) ^ m := by
        exact_mod_cast Nat.pow_le_pow_right (show 0 < 2 by norm_num) hm
  exact thm424_classification (pi_add_self m) (piChar m) (piChar_pm m) (piChar_mul m)
    (fun u v => by
      rw [hcq]
      exact piChar_col m u v)
    (fun s s' => by
      rw [hcq]
      exact piChar_row m s s')
    (by
      rw [hcq]
      exact h8)
    f g h hf hg hh
    (by
      rw [hcq]
      exact hT)

/-! ## Theorem 4.31: parities and the case of two characters

`α, β, γ : G → ℤ` are the `0/1` indicator functions of `A_1, B_1, C_1` and
`f = 1 - 2α`, `g = 1 - 2β`, `h = 1 - 2γ` their `±1` encodings.  We assume that
the character table has a trivial character `χ_{s00} = 1`, and that `4 ∣ q`
(i.e. `m ≥ 2`).

* if `f = ± χ_s` then `a = |A_1| ∈ {0, q/2, q}` is even (`count_of_character`);
* if `f` is `± χ_s` with one reversed sign then `a` is odd (`count_of_defect`).

By the hull criterion (Lemma 4.29) the parities of `a, b, c` agree, which
excludes `|ĥ(s)| = q - 2` when two of the functions are characters. -/

omit [AddCommGroup G] in
/-- The sum of a character: `∑_u χ_s(u) = q` if `χ_s` is trivial, `0` otherwise. -/
theorem char_sum [Fintype G] {R S : Type*} [CommRing R] [DecidableEq S]
    (χ : S → G → R) (q : R)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (s : S) :
    ∑ u, χ s u = if s = s00 then q else 0 := by
  rw [← hrowo s s00]
  exact Finset.sum_congr rfl (fun u _ => by rw [h1 u, mul_one])

/-- Reversing the sign of one term changes a sum by twice that term. -/
theorem sum_defect {S : Type*} [Fintype S] [DecidableEq S] (F : S → ℤ) (t : S) :
    ∑ u, (if u = t then -F u else F u) = ∑ u, F u - 2 * F t := by
  have e : ∀ u, (if u = t then -F u else F u)
      = F u - 2 * (if u = t then F u else 0) := by
    intro u
    by_cases c : u = t
    · have e1 : (if u = t then -F u else F u) = -F u := by simp [c]
      have e2 : (if u = t then F u else 0) = F u := by simp [c]
      rw [e1, e2]
      ring
    · have e1 : (if u = t then -F u else F u) = F u := by simp [c]
      have e2 : (if u = t then F u else 0) = 0 := by simp [c]
      rw [e1, e2]
      ring
  have e3 : ∑ u, (if u = t then F u else 0) = F t := by simp
  rw [Finset.sum_congr rfl (fun u _ => e u), Finset.sum_sub_distrib,
    ← Finset.mul_sum, e3]

omit [AddCommGroup G] in
/-- **Theorem 4.31 (parity, characters).**  If `4 ∣ q` and `1 - 2α = ± χ_s`,
then `a = ∑ α ∈ {0, q/2, q}` is even. -/
theorem count_of_character [Fintype G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s : S) (α : G → ℤ)
    (hfe : ∀ u, 1 - 2 * α u = ε * χ s u) :
    (∑ u, α u) % 2 = 0 := by
  have hs : ∑ u, (1 - 2 * α u) = (Fintype.card G : ℤ) - 2 * ∑ u, α u := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have hs2 : ∑ u, (1 - 2 * α u)
      = ε * (if s = s00 then (Fintype.card G : ℤ) else 0) := by
    rw [← char_sum χ (Fintype.card G : ℤ) hrowo s00 h1 s, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun u _ => hfe u)
  by_cases c : s = s00
  · have e1 : (if s = s00 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
      simp [c]
    rw [e1] at hs2
    rcases hε with e | e <;> rw [e] at hs2 <;> omega
  · have e1 : (if s = s00 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c]
    rw [e1, mul_zero] at hs2
    omega

omit [AddCommGroup G] in
/-- **Theorem 4.31 (parity, one defect).**  If `4 ∣ q` and `1 - 2α` is `± χ_s`
with the sign reversed at exactly one point, then `a = ∑ α` is odd. -/
theorem count_of_defect [Fintype G] [DecidableEq G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s : S) (t : G) (α : G → ℤ)
    (hfe : ∀ u, 1 - 2 * α u = if u = t then -(ε * χ s u) else ε * χ s u) :
    (∑ u, α u) % 2 = 1 := by
  have hs : ∑ u, (1 - 2 * α u) = (Fintype.card G : ℤ) - 2 * ∑ u, α u := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have e : ∑ u, (1 - 2 * α u)
      = ∑ u, (if u = t then -(ε * χ s u) else ε * χ s u) :=
    Finset.sum_congr rfl (fun u _ => hfe u)
  have e3 : ∑ u, (if u = t then -(ε * χ s u) else ε * χ s u)
      = ∑ u, ε * χ s u - 2 * (ε * χ s t) := sum_defect (fun u => ε * χ s u) t
  have hs2 : ∑ u, (1 - 2 * α u)
      = ε * (if s = s00 then (Fintype.card G : ℤ) else 0) - 2 * (ε * χ s t) := by
    rw [e, e3, ← Finset.mul_sum, char_sum χ (Fintype.card G : ℤ) hrowo s00 h1 s]
  by_cases c : s = s00
  · have e1 : (if s = s00 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
      simp [c]
    rw [e1] at hs2
    rcases hε with e' | e' <;> rcases hχ s t with b | b <;> rw [e', b] at hs2 <;> omega
  · have e1 : (if s = s00 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c]
    rw [e1, mul_zero] at hs2
    rcases hε with e' | e' <;> rcases hχ s t with b | b <;> rw [e', b] at hs2 <;> omega

omit [AddCommGroup G] in
/-- **Theorem 4.31 (parity from the Walsh coefficient).**  If `4 ∣ q` and
`|ĥ(s)| = q - 2` for some `s`, where `h = 1 - 2γ`, then `c = ∑ γ` is odd. -/
theorem defect_count_odd [Fintype G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq2 : (2 : ℤ) ≤ (Fintype.card G : ℤ)) (s : S) (γ h : G → ℤ)
    (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (habs : |∑ w, h w * χ s w| = (Fintype.card G : ℤ) - 2) :
    (∑ w, γ w) % 2 = 1 := by
  classical
  have hh : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  obtain ⟨ε, t, hε, hform⟩ := pm_abs_one_defect h (χ s) hh (hχ s) hq2 habs
  exact count_of_defect χ hχ hrowo s00 h1 k hk ε hε s t γ (fun u => by
    rw [← hhγ u]
    exact hform u)

/-- A Walsh coefficient which is neither `±q` nor `±(q - 2)` has absolute value
at most `q - 4`. -/
theorem abs_le_sub_four (q H : ℤ) (h1 : |H| ≤ q) (hp : H % 2 = q % 2)
    (h2 : |H| ≠ q) (h3 : |H| ≠ q - 2) : |H| ≤ q - 4 := by
  rcases abs_cases H with ⟨hx, _⟩ | ⟨hx, _⟩ <;> omega

/-- **Theorem 4.31, two characters (the sum `T`).**  If `f = ε1 χ_{s1}` and
`g = ε2 χ_{s2}`, then `q T = ε1 ε2 q ĥ(s1) · (q or 0)`: `T = 0` unless
`s1 = s2`, in which case `T = ε1 ε2 q ĥ(s1)`. -/
theorem two_characters_T [Fintype G] [DecidableEq G] {R S : Type*} [CommRing R]
    [Fintype S] [DecidableEq S] (χ : S → G → R) (q : R)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (ε1 ε2 : R) (s1 s2 : S) (h : G → R) :
    q * ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * h (u + v)
      = ε1 * q * (ε2 * (if s2 = s1 then q else 0)) * (∑ w, h w * χ s1 w) := by
  have e2 : ∑ v, (ε2 * χ s2 v) * χ s1 v = ε2 * (if s2 = s1 then q else 0) := by
    rw [← hrowo s2 s1, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun v _ => by ring)
  have e := walsh_one_character χ q hmul hcol hrowo ε1 s1 (fun v => ε2 * χ s2 v) h
  simp only [e2] at e
  exact e

/-- The arithmetic of the case of two characters: `T = ± q ĥ` with
`|ĥ| ≤ q - 4` gives `q² - T ≥ 4q`, i.e. `wt(F) ≥ 2q`. -/
theorem hull_case_two (q T H δ : ℤ) (hq : 0 ≤ q) (hδ : δ = 1 ∨ δ = -1)
    (hT : T = δ * q * H) (hH : |H| ≤ q - 4) : 4 * q ≤ q * q - T := by
  have h1 : q * H ≤ q * (q - 4) := mul_le_mul_of_nonneg_left (abs_le.mp hH).2 hq
  have h2 : q * (-H) ≤ q * (q - 4) :=
    mul_le_mul_of_nonneg_left (by linarith [(abs_le.mp hH).1]) hq
  rcases hδ with e | e <;> rw [hT, e] <;> nlinarith [h1, h2]

/-- **Theorem 4.31, the case of two characters.**  Let `4 ∣ q`, let
`f = ε1 χ_s` and `g = ε2 χ_s` be `±` the same character and let `h = 1 - 2γ`
not be `± χ_s`.  If `c = |C_1|` is even (as the hull criterion forces, `a` and
`b` being even by `count_of_character`), then `q² - T ≥ 4q`, i.e.
`wt(F) = (q² - T)/2 ≥ 2q`. -/
theorem thm431_two_characters [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ))
    (ε1 ε2 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1) (s : S)
    (γ h : G → ℤ) (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hc : (∑ w, γ w) % 2 = 0)
    (hnot : |∑ w, h w * χ s w| ≠ (Fintype.card G : ℤ)) :
    4 * (Fintype.card G : ℤ)
      ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, (ε1 * χ s u) * (ε2 * χ s v) * h (u + v) := by
  have hh : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  have hεh : ∀ w, h w * χ s w = 1 ∨ h w * χ s w = -1 := by
    intro w
    rcases hh w with a | a <;> rcases hχ s w with b | b <;> rw [a, b] <;> norm_num
  have bh : |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) ∧
      (∑ w, h w * χ s w) % 2 = (Fintype.card G : ℤ) % 2 :=
    pm_sum_bound (fun w => h w * χ s w) hεh
  have hne : |∑ w, h w * χ s w| ≠ (Fintype.card G : ℤ) - 2 := by
    intro habs
    have hodd := defect_count_odd χ hχ hrowo s00 h1 k hk (by omega) s γ h hγ hhγ habs
    omega
  have hle := abs_le_sub_four (Fintype.card G : ℤ) (∑ w, h w * χ s w) bh.1 bh.2
    hnot hne
  have two := two_characters_T χ (Fintype.card G : ℤ) hmul hcol hrowo ε1 ε2 s s h
  have e1 : (if s = s then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
    simp
  rw [e1] at two
  have hq0 : (Fintype.card G : ℤ) ≠ 0 := by omega
  have hT : ∑ u, ∑ v, (ε1 * χ s u) * (ε2 * χ s v) * h (u + v)
      = (ε1 * ε2) * (Fintype.card G : ℤ) * ∑ w, h w * χ s w :=
    mul_left_cancel₀ hq0 (by linear_combination two)
  have hδ : ε1 * ε2 = 1 ∨ ε1 * ε2 = -1 := by
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rw [a, b] <;> norm_num
  exact hull_case_two (Fintype.card G : ℤ)
    (∑ u, ∑ v, (ε1 * χ s u) * (ε2 * χ s v) * h (u + v)) (∑ w, h w * χ s w)
    (ε1 * ε2) (by omega) hδ hT hle

/-! ## Theorem 4.31: the cases of three characters and of one character -/

omit [AddCommGroup G] in
/-- If `4 ∣ q`, `h = 1 - 2γ` is not `± χ_s` and `c = |C_1|` is even, then
`|ĥ(s)| ≤ q - 4`: the value `q - 2` would make `c` odd (`defect_count_odd`). -/
theorem coef_le_sub_four [Fintype G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ)) (s : S) (γ h : G → ℤ)
    (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hc : (∑ w, γ w) % 2 = 0)
    (hnot : |∑ w, h w * χ s w| ≠ (Fintype.card G : ℤ)) :
    |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4 := by
  have hh : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  have hεh : ∀ w, h w * χ s w = 1 ∨ h w * χ s w = -1 := by
    intro w
    rcases hh w with a | a <;> rcases hχ s w with b | b <;> rw [a, b] <;> norm_num
  have bh : |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) ∧
      (∑ w, h w * χ s w) % 2 = (Fintype.card G : ℤ) % 2 :=
    pm_sum_bound (fun w => h w * χ s w) hεh
  have hne : |∑ w, h w * χ s w| ≠ (Fintype.card G : ℤ) - 2 := by
    intro habs
    have hodd := defect_count_odd χ hχ hrowo s00 h1 k hk (by omega) s γ h hγ hhγ habs
    omega
  exact abs_le_sub_four (Fintype.card G : ℤ) (∑ w, h w * χ s w) bh.1 bh.2 hnot hne

/-- **Theorem 4.31, the case of three characters.**  If `f, g, h` are all `±`
characters then `T ∈ {0, ±q²}`: either the word is zero (`q² - T = 0`) or
`q² - T ≥ q² ≥ 4q`, i.e. `wt(F) ≥ 2q`. -/
theorem thm431_three_characters [Fintype G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ))
    (ε1 ε2 ε3 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1)
    (hε3 : ε3 = 1 ∨ ε3 = -1) (s1 s2 s3 : S) :
    (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) = 0 ∨
      4 * (Fintype.card G : ℤ)
        ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
          - ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) := by
  have e : ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v))
      = ε1 * ε2 * ε3 * ∑ u, ∑ v, χ s1 u * χ s2 v * χ s3 (u + v) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun v _ => by ring)
  have hδ : ε1 * ε2 * ε3 = 1 ∨ ε1 * ε2 * ε3 = -1 := by
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hε3 with c | c <;>
      rw [a, b, c] <;> norm_num
  have hqq : 4 * (Fintype.card G : ℤ) ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ) := by
    nlinarith [hq]
  rw [e, walsh_three_characters χ (Fintype.card G : ℤ) hmul hrowo s1 s2 s3]
  by_cases c1 : s1 = s3
  · by_cases c2 : s2 = s3
    · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c1]
      have e2 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c2]
      rw [e1, e2]
      rcases hδ with d | d
      · left
        rw [d]
        ring
      · right
        rw [d]
        nlinarith [hqq, mul_self_nonneg (Fintype.card G : ℤ)]
    · have e2 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c2]
      right
      rw [e2, mul_zero, mul_zero, sub_zero]
      exact hqq
  · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c1]
    right
    rw [e1, zero_mul, mul_zero, sub_zero]
    exact hqq

/-- The arithmetic of the case of one character: `T = ± ĝ ĥ` with
`|ĝ|, |ĥ| ≤ q - 4` gives `q² - T ≥ 8q - 16 ≥ 4q`. -/
theorem hull_case_one_int (q T X Y ε : ℤ) (hq : 4 ≤ q) (hε : ε = 1 ∨ ε = -1)
    (hT : T = ε * X * Y) (hX : |X| ≤ q - 4) (hY : |Y| ≤ q - 4) :
    4 * q ≤ q * q - T := by
  have hp : |X * Y| ≤ (q - 4) * (q - 4) := by
    rw [abs_mul]
    exact mul_le_mul hX hY (abs_nonneg _) (by omega)
  have hb := abs_le.mp (le_refl |X * Y|)
  rcases hε with e | e <;> rw [hT, e] <;> nlinarith [hp, hb.1, hb.2]

/-- **Theorem 4.31, the case of one character.**  Let `4 ∣ q`, let
`f = ε χ_s` be `±` a character and let `g = 1 - 2β`, `h = 1 - 2γ` not be
`± χ_s`.  If `b = |B_1|` and `c = |C_1|` are even (as the hull criterion
forces, `a` being even by `count_of_character`), then `q² - T ≥ 4q`, i.e.
`wt(F) ≥ 2q`.  (Without the parity condition one only gets `2q - 2`, attained
when `|ĝ(s)| = |ĥ(s)| = q - 2`.) -/
theorem thm431_one_character [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ)) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (s : S)
    (β γ g h : G → ℤ) (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hgβ : ∀ v, g v = 1 - 2 * β v) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hb : (∑ v, β v) % 2 = 0) (hc : (∑ w, γ w) % 2 = 0)
    (hgn : |∑ v, g v * χ s v| ≠ (Fintype.card G : ℤ))
    (hhn : |∑ w, h w * χ s w| ≠ (Fintype.card G : ℤ)) :
    4 * (Fintype.card G : ℤ)
      ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, (ε * χ s u) * g v * h (u + v) := by
  have hg4 := coef_le_sub_four χ hχ hrowo s00 h1 k hk hq s β g hβ hgβ hb hgn
  have hh4 := coef_le_sub_four χ hχ hrowo s00 h1 k hk hq s γ h hγ hhγ hc hhn
  have hw := walsh_one_character χ (Fintype.card G : ℤ) hmul hcol hrowo ε s g h
  have hq0 : (Fintype.card G : ℤ) ≠ 0 := by omega
  have hT : ∑ u, ∑ v, (ε * χ s u) * g v * h (u + v)
      = ε * (∑ v, g v * χ s v) * (∑ w, h w * χ s w) :=
    mul_left_cancel₀ hq0 (by linear_combination hw)
  exact hull_case_one_int (Fintype.card G : ℤ)
    (∑ u, ∑ v, (ε * χ s u) * g v * h (u + v)) (∑ v, g v * χ s v)
    (∑ w, h w * χ s w) ε hq hε hT hg4 hh4

/-! ## The hypotheses of Theorem 4.31 hold for `F_2^m`, `m ≥ 2` -/

/-- The Walsh function `χ_0` of `F_2^m` is the trivial character. -/
theorem piChar_zero (m : ℕ) (u : Fin m → ZMod 2) : piChar m 0 u = 1 := by
  have h : ∀ x : ZMod 2, zmod2Char 0 x = 1 := by decide
  unfold piChar
  exact Finset.prod_eq_one (fun i _ => h (u i))

/-- For `m ≥ 2` the order `q = 2^m` of `F_2^m` is divisible by `4`. -/
theorem pi_card_four (m : ℕ) (hm : 2 ≤ m) :
    ∃ k : ℤ, ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = 4 * k := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
  refine ⟨2 ^ n, ?_⟩
  rw [pi_card]
  push_cast
  ring

/-! ## Theorem 4.31: the case of no character

If none of `f, g, h` is `±` a character, there are two subcases.

* Some function, say `h`, has `|ĥ(s)| ≤ q - 4` for all `s`: the estimate of
  Step 1 of Theorem 4.24 with `q - 4` in place of `q - 2` gives `T ≤ q (q - 4)`,
  hence `wt(F) ≥ 2q` (`thm431_small_coefficient`).
* Each of `f, g, h` is `±` a character with one reversed sign.  When the three
  characters coincide the word is, up to complement, `R_x + C_y + T_w`, of
  weight `3q - 6` or `3q - 2` (`three_defects_T`, `thm431_three_defects`). -/

/-- Integer form of `triple_bound`: if `|h| ≤ c` then `2 x y h ≤ c (x² + y²)`. -/
theorem triple_bound_int (x y h c : ℤ) (h1 : -c ≤ h) (h3 : h ≤ c) :
    2 * (x * y * h) ≤ c * (x ^ 2 + y ^ 2) := by
  have hc : 0 ≤ c := by linarith
  rcases le_total 0 (x * y) with hxy | hxy
  · have e1 : x * y * h ≤ x * y * c := mul_le_mul_of_nonneg_left h3 hxy
    have e2 : 0 ≤ c * (x - y) ^ 2 := mul_nonneg hc (sq_nonneg _)
    nlinarith [e1, e2]
  · have e1 : x * y * h ≤ x * y * (-c) := mul_le_mul_of_nonpos_left h1 hxy
    have e2 : 0 ≤ c * (x + y) ^ 2 := mul_nonneg hc (sq_nonneg _)
    nlinarith [e1, e2]

/-- Step 1 of Theorem 4.24 with a general bound `c` on `|ĥ|`, over `ℤ`:
`2 ∑ f̂ ĝ ĥ ≤ 2 c q²`. -/
theorem walsh_step1_int {S : Type*} [Fintype S] (f g h : S → ℤ) (q c : ℤ)
    (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hh : ∀ s, |h s| ≤ c) :
    2 * ∑ s, f s * g s * h s ≤ 2 * c * q ^ 2 := by
  have e : ∑ s, c * (f s ^ 2 + g s ^ 2) = 2 * c * q ^ 2 := by
    rw [← Finset.mul_sum, Finset.sum_add_distrib, hf, hg]
    ring
  calc 2 * ∑ s, f s * g s * h s
      = ∑ s, 2 * (f s * g s * h s) := by rw [Finset.mul_sum]
    _ ≤ ∑ s, c * (f s ^ 2 + g s ^ 2) :=
        Finset.sum_le_sum (fun s _ => triple_bound_int (f s) (g s) (h s) c
          (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2)
    _ = 2 * c * q ^ 2 := e

/-- **Theorem 4.31, no character, first subcase.**  If `|ĥ(s)| ≤ q - 4` for
all `s`, then `q² - T ≥ 4q`, i.e. `wt(F) ≥ 2q`. -/
theorem thm431_small_coefficient [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (χ : S → G → ℤ)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4) :
    4 * (Fintype.card G : ℤ)
      ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have par : ∀ k : G → ℤ, (∀ u, k u = 1 ∨ k u = -1) →
      ∑ s, (∑ u, k u * χ s u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := by
    intro k hk
    have e : ∑ u, k u ^ 2 = ∑ _u : G, (1 : ℤ) :=
      Finset.sum_congr rfl (fun u _ => by
        rcases hk u with a | a <;> rw [a] <;> norm_num)
    rw [walsh_parseval χ (Fintype.card G : ℤ) hcol k, e]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    ring
  have htr := walsh_triple χ (Fintype.card G : ℤ) hmul hcol f g h
  have step : 2 * ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      ≤ 2 * ((Fintype.card G : ℤ) - 4) * (Fintype.card G : ℤ) ^ 2 :=
    walsh_step1_int (fun s => ∑ u, f u * χ s u) (fun s => ∑ v, g v * χ s v)
      (fun s => ∑ w, h w * χ s w) (Fintype.card G : ℤ) ((Fintype.card G : ℤ) - 4)
      (par f hf) (par g hg) hh4
  rw [htr] at step
  have h2 : (2 * (Fintype.card G : ℤ)) * ∑ u, ∑ v, f u * g v * h (u + v)
      ≤ (2 * (Fintype.card G : ℤ))
        * (((Fintype.card G : ℤ) - 4) * (Fintype.card G : ℤ)) := by
    nlinarith [step]
  have h3 : ∑ u, ∑ v, f u * g v * h (u + v)
      ≤ ((Fintype.card G : ℤ) - 4) * (Fintype.card G : ℤ) :=
    le_of_mul_le_mul_left h2 (by omega)
  nlinarith [h3]

/-- For `a, b, c ∈ {0,1}`: `(1-2a)(1-2b)(1-2c) = 1 - 2 ((a+b+c) mod 2)`. -/
theorem sign_product_parity (a b c : ℤ) (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (hc : c = 0 ∨ c = 1) :
    (1 - 2 * a) * (1 - 2 * b) * (1 - 2 * c) = 1 - 2 * ((a + b + c) % 2) := by
  rw [parity_identity a b c ha hb hc]
  ring

/-- A function with one reversed sign, written with the indicator of the point. -/
theorem defect_as_indicator {S : Type*} [DecidableEq S] (a : ℤ) (u t : S) :
    (if u = t then -a else a) = a * (1 - 2 * (if u = t then 1 else 0)) := by
  by_cases c : u = t
  · have e1 : (if u = t then -a else a) = -a := by simp [c]
    have e2 : (if u = t then (1 : ℤ) else 0) = 1 := by simp [c]
    rw [e1, e2]
    ring
  · have e1 : (if u = t then -a else a) = a := by simp [c]
    have e2 : (if u = t then (1 : ℤ) else 0) = 0 := by simp [c]
    rw [e1, e2]
    ring

/-- **Theorem 4.31, three defects at the same character (the sum `T`).**
Let `f = ε1 χ (1 - 2·1_x)`, `g = ε2 χ (1 - 2·1_y)`, `h = ε3 χ (1 - 2·1_w)` be
`±` the same character with the sign reversed at `x`, `y`, `w` respectively.
Then `T = ε1 ε2 ε3 (q² - 2 (3q - 6 + 4 [x + y = w]))`
`= ε (q² - 6q + 12 - 8 [x + y = w])`: up to complement the word is
`R_x + C_y + T_w`, whose weight is given by the weight formula (Lemma 4.20). -/
theorem three_defects_T [Fintype G] [DecidableEq G] (χ : G → ℤ)
    (hmul : ∀ u v, χ (u + v) = χ u * χ v) (hsq : ∀ u, χ u ^ 2 = 1)
    (ε1 ε2 ε3 : ℤ) (x y w : G) (α β γ f g h : G → ℤ)
    (hα : ∀ u, α u = if u = x then 1 else 0)
    (hβ : ∀ v, β v = if v = y then 1 else 0)
    (hγ : ∀ t, γ t = if t = w then 1 else 0)
    (hf : ∀ u, f u = ε1 * χ u * (1 - 2 * α u))
    (hg : ∀ v, g v = ε2 * χ v * (1 - 2 * β v))
    (hh : ∀ t, h t = ε3 * χ t * (1 - 2 * γ t)) :
    ∑ u, ∑ v, f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * ((Fintype.card G : ℤ) * (Fintype.card G : ℤ)
          - 2 * (3 * (Fintype.card G : ℤ) - 6 + 4 * (if x + y = w then 1 else 0))) := by
  have a01 : ∀ u, α u = 0 ∨ α u = 1 := by
    intro u
    rw [hα u]
    by_cases c : u = x
    · right
      simp [c]
    · left
      simp [c]
  have b01 : ∀ v, β v = 0 ∨ β v = 1 := by
    intro v
    rw [hβ v]
    by_cases c : v = y
    · right
      simp [c]
    · left
      simp [c]
  have c01 : ∀ t, γ t = 0 ∨ γ t = 1 := by
    intro t
    rw [hγ t]
    by_cases c : t = w
    · right
      simp [c]
    · left
      simp [c]
  have pt : ∀ u v, f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * (1 - 2 * ((α u + β v + γ (u + v)) % 2)) := by
    intro u v
    rw [hf u, hg v, hh (u + v), hmul u v,
      ← sign_product_parity (α u) (β v) (γ (u + v)) (a01 u) (b01 v) (c01 (u + v))]
    linear_combination
      (ε1 * ε2 * ε3 * (1 - 2 * α u) * (1 - 2 * β v) * (1 - 2 * γ (u + v)) * χ v ^ 2)
          * hsq u
        + (ε1 * ε2 * ε3 * (1 - 2 * α u) * (1 - 2 * β v) * (1 - 2 * γ (u + v))) * hsq v
  have e1 : ∑ u, ∑ v, f u * g v * h (u + v)
      = ε1 * ε2 * ε3 * ∑ u, ∑ v, (1 - 2 * ((α u + β v + γ (u + v)) % 2)) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun v _ => pt u v)
  have e2 : ∑ u, ∑ v, (1 - 2 * ((α u + β v + γ (u + v)) % 2))
      = (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - 2 * ∑ u, ∑ v, (α u + β v + γ (u + v)) % 2 :=
    walsh_weight (fun u v => (α u + β v + γ (u + v)) % 2)
  have e3 : ∑ u, ∑ v, (α u + β v + γ (u + v)) % 2
      = (Fintype.card G : ℤ) * (∑ u, α u + ∑ v, β v + ∑ t, γ t)
        - 2 * ((∑ u, α u) * (∑ v, β v) + (∑ v, β v) * (∑ t, γ t)
            + (∑ u, α u) * (∑ t, γ t))
        + 4 * ∑ u, ∑ v, α u * β v * γ (u + v) :=
    weight_formula (fun u v : G => u + v) dyadic_row_bijective dyadic_col_bijective
      α β γ a01 b01 c01
  have sa : ∑ u, α u = 1 := by
    rw [Finset.sum_congr rfl (fun u _ => hα u)]
    simp
  have sb : ∑ v, β v = 1 := by
    rw [Finset.sum_congr rfl (fun v _ => hβ v)]
    simp
  have sc : ∑ t, γ t = 1 := by
    rw [Finset.sum_congr rfl (fun t _ => hγ t)]
    simp
  have sz : ∑ u, ∑ v, α u * β v * γ (u + v) = if x + y = w then 1 else 0 :=
    calc ∑ u, ∑ v, α u * β v * γ (u + v)
        = ∑ v, α x * β v * γ (x + v) :=
          Finset.sum_eq_single x
            (fun u _ hu => Finset.sum_eq_zero (fun v _ => by
              rw [hα u]
              simp [hu]))
            (fun hn => absurd (Finset.mem_univ x) hn)
      _ = α x * β y * γ (x + y) :=
          Finset.sum_eq_single y
            (fun v _ hv => by
              rw [hβ v]
              simp [hv])
            (fun hn => absurd (Finset.mem_univ y) hn)
      _ = if x + y = w then 1 else 0 := by
          rw [hα x, hβ y, hγ (x + y)]
          simp
  rw [e1, e2, e3, sa, sb, sc, sz]
  ring

/-- **Theorem 4.31, no character, three defects at the same character.**
Under the hypotheses of `three_defects_T`, with `q ≥ 4`:
`q² - T ≥ 2 (3q - 6)`, i.e. `wt(F) ≥ 3q - 6`.  For `ε = 1` the weight is
exactly `3q - 6` (non-concurrent lines) or `3q - 2` (concurrent lines); for
`ε = -1` it is at least `q² - 3q + 2 ≥ 3q - 6`. -/
theorem thm431_three_defects [Fintype G] [DecidableEq G] (χ : G → ℤ)
    (hmul : ∀ u v, χ (u + v) = χ u * χ v) (hsq : ∀ u, χ u ^ 2 = 1)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ))
    (ε1 ε2 ε3 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1)
    (hε3 : ε3 = 1 ∨ ε3 = -1) (x y w : G) (α β γ f g h : G → ℤ)
    (hα : ∀ u, α u = if u = x then 1 else 0)
    (hβ : ∀ v, β v = if v = y then 1 else 0)
    (hγ : ∀ t, γ t = if t = w then 1 else 0)
    (hf : ∀ u, f u = ε1 * χ u * (1 - 2 * α u))
    (hg : ∀ v, g v = ε2 * χ v * (1 - 2 * β v))
    (hh : ∀ t, h t = ε3 * χ t * (1 - 2 * γ t)) :
    2 * (3 * (Fintype.card G : ℤ) - 6)
      ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have hδ : ε1 * ε2 * ε3 = 1 ∨ ε1 * ε2 * ε3 = -1 := by
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hε3 with c | c <;>
      rw [a, b, c] <;> norm_num
  have hpos : 0 ≤ ((Fintype.card G : ℤ) - 2) * ((Fintype.card G : ℤ) - 4) :=
    mul_nonneg (by omega) (by omega)
  rw [three_defects_T χ hmul hsq ε1 ε2 ε3 x y w α β γ f g h hα hβ hγ hf hg hh]
  by_cases c : x + y = w
  · have e : (if x + y = w then (1 : ℤ) else 0) = 1 := by simp [c]
    rw [e]
    rcases hδ with d | d <;> rw [d] <;> nlinarith [hpos]
  · have e : (if x + y = w then (1 : ℤ) else 0) = 0 := by simp [c]
    rw [e]
    rcases hδ with d | d <;> rw [d] <;> nlinarith [hpos]

/-! ## Theorem 4.31: three defects at characters that are not all equal

`f, g, h` are `±` characters `χ_{s1}, χ_{s2}, χ_{s3}` with one reversed sign
each, and `s1, s2, s3` are not all equal.  Writing `h = h_0 - 2 h_0 1_w` with
`h_0 = ε3 χ_{s3}` we get `T = T_1 - 2 X`, where

* `T_1 = ε3 f̂(s3) ĝ(s3)` and `|f̂(s3)|, |ĝ(s3)| ∈ {2, q - 2}`, not both `q - 2`,
  so `|T_1| ≤ 2 (q - 2)`;
* `X = ∑_{u+v=w} ± 1` has `|X| ≤ q`.

Hence `T ≤ 4q - 4` and `q² - T ≥ q² - 4q + 4 ≥ 2 (3q - 6)` for `q ≥ 8`.  This
estimate is cruder than the paper's exact evaluation but needs no computer
check for `q = 8`. -/

/-- If `h = ε χ_{s0}` is `±` a character, the convolution identity collapses to
`q T = f̂(s0) ĝ(s0) ε q`. -/
theorem walsh_last_character [Fintype G] [DecidableEq G] {R S : Type*} [CommRing R]
    [Fintype S] [DecidableEq S] (χ : S → G → R) (q : R)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then q else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (ε : R) (s0 : S) (f g : G → R) :
    q * ∑ u, ∑ v, f u * g v * (ε * χ s0 (u + v))
      = (∑ u, f u * χ s0 u) * (∑ v, g v * χ s0 v) * (ε * q) := by
  have e : ∀ s, ∑ w, (ε * χ s0 w) * χ s w = ε * (if s0 = s then q else 0) := by
    intro s
    rw [← hrowo s0 s, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun w _ => by ring)
  have e2 : ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v)
        * (ε * (if s0 = s then q else 0))
      = (∑ u, f u * χ s0 u) * (∑ v, g v * χ s0 v)
        * (ε * (if s0 = s0 then q else 0)) :=
    Finset.sum_eq_single s0 (fun s _ hs => by simp [Ne.symm hs])
      (fun hn => absurd (Finset.mem_univ s0) hn)
  have e3 := walsh_triple χ q hmul hcol f g (fun w => ε * χ s0 w)
  simp only [e] at e3
  rw [← e3, e2]
  simp

omit [AddCommGroup G] in
/-- The Walsh coefficients of a character with one reversed sign:
`f̂(s) = ε (q [s1 = s] - 2 χ_{s1}(x) χ_s(x))`. -/
theorem defect_coef [Fintype G] [DecidableEq G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (q : ℤ)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u = if s = s' then q else 0)
    (ε1 : ℤ) (s1 s : S) (x : G) (α f : G → ℤ)
    (hα : ∀ u, α u = if u = x then 1 else 0)
    (hf : ∀ u, f u = ε1 * χ s1 u * (1 - 2 * α u)) :
    ∑ u, f u * χ s u
      = ε1 * (if s1 = s then q else 0) - 2 * (ε1 * χ s1 x * χ s x) := by
  have e : ∀ u, f u * χ s u = ε1 * (χ s1 u * χ s u)
      - 2 * ((if u = x then (1 : ℤ) else 0) * (ε1 * χ s1 u * χ s u)) := by
    intro u
    rw [hf u, hα u]
    ring
  have p1 : ∑ u, ε1 * (χ s1 u * χ s u) = ε1 * (if s1 = s then q else 0) := by
    rw [← Finset.mul_sum, hrowo s1 s]
  have p2 : ∑ u, 2 * ((if u = x then (1 : ℤ) else 0) * (ε1 * χ s1 u * χ s u))
      = 2 * (ε1 * χ s1 x * χ s x) := by
    rw [← Finset.mul_sum]
    simp
  rw [Finset.sum_congr rfl (fun u _ => e u), Finset.sum_sub_distrib, p1, p2]

/-- `|ε q - 2 ε p²| = q - 2` for signs `ε, p`. -/
theorem coef_bound_eq (q ε p : ℤ) (hq : 2 ≤ q) (hε : ε = 1 ∨ ε = -1)
    (hp : p = 1 ∨ p = -1) : |ε * q - 2 * (ε * p * p)| ≤ q - 2 := by
  rw [abs_le]
  rcases hε with e | e <;> rcases hp with b | b <;> rw [e, b] <;> constructor <;> omega

/-- `|ε · 0 - 2 ε p r| = 2` for signs `ε, p, r`. -/
theorem coef_bound_ne (ε p r : ℤ) (hε : ε = 1 ∨ ε = -1) (hp : p = 1 ∨ p = -1)
    (hr : r = 1 ∨ r = -1) : |ε * 0 - 2 * (ε * p * r)| ≤ 2 := by
  rw [abs_le]
  rcases hε with e | e <;> rcases hp with b | b <;> rcases hr with d | d <;>
    rw [e, b, d] <;> constructor <;> omega

/-- **Theorem 4.31, no character, three defects at characters not all equal.**
Let `q ≥ 8` and let `f, g, h` be `± χ_{s1}, ± χ_{s2}, ± χ_{s3}` with the sign
reversed at `x, y, w` respectively, where `s1, s2, s3` are not all equal.  Then
`q² - T ≥ 2 (3q - 6)`, i.e. `wt(F) ≥ 3q - 6`. -/
theorem thm431_three_defects_mixed [Fintype G] [DecidableEq G] {S : Type*}
    [Fintype S] [DecidableEq S] (χ : S → G → ℤ)
    (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (ε1 ε2 ε3 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1)
    (hε3 : ε3 = 1 ∨ ε3 = -1) (s1 s2 s3 : S) (hne : ¬ (s1 = s3 ∧ s2 = s3))
    (x y w : G) (α β γ f g h : G → ℤ)
    (hα : ∀ u, α u = if u = x then 1 else 0)
    (hβ : ∀ v, β v = if v = y then 1 else 0)
    (hγ : ∀ t, γ t = if t = w then 1 else 0)
    (hf : ∀ u, f u = ε1 * χ s1 u * (1 - 2 * α u))
    (hg : ∀ v, g v = ε2 * χ s2 v * (1 - 2 * β v))
    (hh : ∀ t, h t = ε3 * χ s3 t * (1 - 2 * γ t)) :
    2 * (3 * (Fintype.card G : ℤ) - 6)
      ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have a01 : ∀ u, α u = 0 ∨ α u = 1 := by
    intro u
    rw [hα u]
    by_cases c : u = x
    · right
      simp [c]
    · left
      simp [c]
  have b01 : ∀ v, β v = 0 ∨ β v = 1 := by
    intro v
    rw [hβ v]
    by_cases c : v = y
    · right
      simp [c]
    · left
      simp [c]
  have c01 : ∀ t, γ t = 0 ∨ γ t = 1 := by
    intro t
    rw [hγ t]
    by_cases c : t = w
    · right
      simp [c]
    · left
      simp [c]
  have hf1 : ∀ u, f u = 1 ∨ f u = -1 := by
    intro u
    rw [hf u]
    rcases hε1 with e | e <;> rcases hχ s1 u with b | b <;> rcases a01 u with a | a <;>
      rw [e, b, a] <;> norm_num
  have hg1 : ∀ v, g v = 1 ∨ g v = -1 := by
    intro v
    rw [hg v]
    rcases hε2 with e | e <;> rcases hχ s2 v with b | b <;> rcases b01 v with a | a <;>
      rw [e, b, a] <;> norm_num
  -- the decomposition `T = T_1 - 2 X`
  have split : ∑ u, ∑ v, f u * g v * h (u + v)
      = ∑ u, ∑ v, f u * g v * (ε3 * χ s3 (u + v))
        - 2 * ∑ u, ∑ v, f u * g v * (ε3 * χ s3 (u + v)) * γ (u + v) := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl (fun v _ => by
      rw [hh (u + v)]
      ring)
  -- the term `T_1`
  have hq0 : (Fintype.card G : ℤ) ≠ 0 := by omega
  have hT1 := walsh_last_character χ (Fintype.card G : ℤ) hmul hcol hrowo ε3 s3 f g
  have hT1' : ∑ u, ∑ v, f u * g v * (ε3 * χ s3 (u + v))
      = ε3 * ((∑ u, f u * χ s3 u) * (∑ v, g v * χ s3 v)) :=
    mul_left_cancel₀ hq0 (by linear_combination hT1)
  have hA := defect_coef χ (Fintype.card G : ℤ) hrowo ε1 s1 s3 x α f hα hf
  have hB := defect_coef χ (Fintype.card G : ℤ) hrowo ε2 s2 s3 y β g hβ hg
  have hAb : |∑ u, f u * χ s3 u| ≤ (Fintype.card G : ℤ) - 2 ∧
      (s1 ≠ s3 → |∑ u, f u * χ s3 u| ≤ 2) := by
    rw [hA]
    by_cases c : s1 = s3
    · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c]
      rw [e1, c]
      exact ⟨coef_bound_eq (Fintype.card G : ℤ) ε1 (χ s3 x) (by omega) hε1 (hχ s3 x),
        fun hn => absurd rfl hn⟩
    · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c]
      rw [e1]
      have b2 := coef_bound_ne ε1 (χ s1 x) (χ s3 x) hε1 (hχ s1 x) (hχ s3 x)
      exact ⟨le_trans b2 (by omega), fun _ => b2⟩
  have hBb : |∑ v, g v * χ s3 v| ≤ (Fintype.card G : ℤ) - 2 ∧
      (s2 ≠ s3 → |∑ v, g v * χ s3 v| ≤ 2) := by
    rw [hB]
    by_cases c : s2 = s3
    · have e1 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c]
      rw [e1, c]
      exact ⟨coef_bound_eq (Fintype.card G : ℤ) ε2 (χ s3 y) (by omega) hε2 (hχ s3 y),
        fun hn => absurd rfl hn⟩
    · have e1 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c]
      rw [e1]
      have b2 := coef_bound_ne ε2 (χ s2 y) (χ s3 y) hε2 (hχ s2 y) (hχ s3 y)
      exact ⟨le_trans b2 (by omega), fun _ => b2⟩
  have hAB : |(∑ u, f u * χ s3 u) * (∑ v, g v * χ s3 v)|
      ≤ 2 * ((Fintype.card G : ℤ) - 2) := by
    rw [abs_mul]
    by_cases c1 : s1 = s3
    · have c2 : s2 ≠ s3 := fun c2 => hne ⟨c1, c2⟩
      calc |∑ u, f u * χ s3 u| * |∑ v, g v * χ s3 v|
          ≤ ((Fintype.card G : ℤ) - 2) * 2 :=
            mul_le_mul hAb.1 (hBb.2 c2) (abs_nonneg _) (by omega)
        _ = 2 * ((Fintype.card G : ℤ) - 2) := by ring
    · exact mul_le_mul (hAb.2 c1) hBb.1 (abs_nonneg _) (by norm_num)
  have hT1b : ∑ u, ∑ v, f u * g v * (ε3 * χ s3 (u + v))
      ≤ 2 * ((Fintype.card G : ℤ) - 2) := by
    rw [hT1']
    have hb := abs_le.mp hAB
    rcases hε3 with e | e <;> rw [e] <;> linarith [hb.1, hb.2]
  -- the term `X`
  have sc : ∑ t, γ t = 1 := by
    rw [Finset.sum_congr rfl (fun t _ => hγ t)]
    simp
  have hγrow : ∀ u, ∑ v, γ (u + v) = 1 :=
    fun u => Eq.trans ((dyadic_row_bijective u).sum_comp γ) sc
  have hterm : ∀ u v, -γ (u + v) ≤ f u * g v * (ε3 * χ s3 (u + v)) * γ (u + v) := by
    intro u v
    rcases hf1 u with a | a <;> rcases hg1 v with b | b <;> rcases hε3 with e | e <;>
      rcases hχ s3 (u + v) with d | d <;> rcases c01 (u + v) with k | k <;>
      rw [a, b, e, d, k] <;> norm_num
  have hneg : ∑ u : G, ∑ v, -γ (u + v) = -(Fintype.card G : ℤ) := by
    have e : ∀ u : G, ∑ v, -γ (u + v) = -1 := fun u => by
      rw [Finset.sum_neg_distrib, hγrow u]
    rw [Finset.sum_congr rfl (fun u _ => e u), Finset.sum_neg_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have hX : -(Fintype.card G : ℤ)
      ≤ ∑ u, ∑ v, f u * g v * (ε3 * χ s3 (u + v)) * γ (u + v) := by
    rw [← hneg]
    exact Finset.sum_le_sum (fun u _ => Finset.sum_le_sum (fun v _ => hterm u v))
  have hpos : 0 ≤ ((Fintype.card G : ℤ) - 2) * ((Fintype.card G : ℤ) - 8) :=
    mul_nonneg (by omega) (by omega)
  rw [split]
  nlinarith [hT1b, hX, hpos]

/-! ## Theorem 4.31, assembled: `d(Hull(C_RCD(m))) ≥ 2q` for `q ≥ 8`

Each of `f = 1 - 2α`, `g = 1 - 2β`, `h = 1 - 2γ` is of exactly one of three
types (`walsh_type`): *small* (`|f̂(s)| ≤ q - 4` for all `s`), a *character*
(and then `a = |A_1|` is even), or a *defect* (a character with one reversed
sign, and then `a` is odd).  For a word of the hull the parities of `a, b, c`
agree (Lemma 4.29), so either some function is small, or all three are
characters, or all three are defects. -/

omit [AddCommGroup G] in
/-- The three types of a `±1` function `h = 1 - 2γ`, with the parity of
`c = |C_1|` in the last two. -/
theorem walsh_type [Fintype G] [DecidableEq G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (4 : ℤ) ≤ (Fintype.card G : ℤ)) (γ h : G → ℤ)
    (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w) :
    (∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4) ∨
    ((∃ ε : ℤ, ∃ s : S, (ε = 1 ∨ ε = -1) ∧ ∀ w, h w = ε * χ s w) ∧
        (∑ w, γ w) % 2 = 0) ∨
    ((∃ ε : ℤ, ∃ s : S, ∃ t : G, (ε = 1 ∨ ε = -1) ∧
          ∀ w, h w = ε * χ s w * (1 - 2 * (if w = t then 1 else 0))) ∧
        (∑ w, γ w) % 2 = 1) := by
  have hh : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  by_cases hs : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4
  · left
    exact hs
  · right
    obtain ⟨s, hs'⟩ := not_forall.mp hs
    have hεh : ∀ w, h w * χ s w = 1 ∨ h w * χ s w = -1 := by
      intro w
      rcases hh w with a | a <;> rcases hχ s w with b | b <;> rw [a, b] <;> norm_num
    have bh : |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) ∧
        (∑ w, h w * χ s w) % 2 = (Fintype.card G : ℤ) % 2 :=
      pm_sum_bound (fun w => h w * χ s w) hεh
    obtain ⟨b1, b2⟩ := bh
    have hcases : |∑ w, h w * χ s w| = (Fintype.card G : ℤ) ∨
        |∑ w, h w * χ s w| = (Fintype.card G : ℤ) - 2 := by
      rcases abs_cases (∑ w, h w * χ s w) with ⟨hx, _⟩ | ⟨hx, _⟩ <;> omega
    rcases hcases with hc | hc
    · left
      obtain ⟨ε, hε, hform⟩ := pm_abs_character h (χ s) hh (hχ s) hc
      exact ⟨⟨ε, s, hε, hform⟩,
        count_of_character χ hrowo s00 h1 k hk ε hε s γ (fun u => by
          rw [← hhγ u]
          exact hform u)⟩
    · right
      obtain ⟨ε, t, hε, hform⟩ := pm_abs_one_defect h (χ s) hh (hχ s) (by omega) hc
      refine ⟨⟨ε, s, t, hε, fun w => ?_⟩,
        defect_count_odd χ hχ hrowo s00 h1 k hk (by omega) s γ h hγ hhγ hc⟩
      rw [hform w]
      exact defect_as_indicator (ε * χ s w) w t

/-- `T(f, g, h) = T(g, f, h)`: the symmetry `(u, v) ↦ (v, u)`. -/
theorem T_swap12 [Fintype G] (f g h : G → ℤ) :
    ∑ u, ∑ v, f u * g v * h (u + v) = ∑ u, ∑ v, g u * f v * h (u + v) := by
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun v _ => Finset.sum_congr rfl (fun u _ => by
    rw [add_comm u v]
    ring))

/-- `T(f, g, h) = T(f, h, g)`: the shear `(u, v) ↦ (u, u + v)`. -/
theorem T_swap23 [Fintype G] (hG : ∀ x : G, x + x = 0) (f g h : G → ℤ) :
    ∑ u, ∑ v, f u * g v * h (u + v) = ∑ u, ∑ v, f u * h v * g (u + v) := by
  refine Finset.sum_congr rfl (fun u _ => ?_)
  have e : ∑ w, f u * g (u + w) * h (u + (u + w)) = ∑ v, f u * g v * h (u + v) :=
    (dyadic_row_bijective u).sum_comp (fun v => f u * g v * h (u + v))
  refine Eq.trans e.symm (Finset.sum_congr rfl (fun w _ => ?_))
  rw [shear_label hG u w]
  ring

/-- **Theorem 4.31 (lower bound, `q ≥ 8`).**  Let `G` be an elementary abelian
2-group of order `q ≥ 8`, `4 ∣ q`, with a `±1`-valued character table having a
trivial character.  Let `α, β, γ` be the indicator functions of `A_1, B_1, C_1`
with `a ≡ b ≡ c (mod 2)`, i.e. the word `F(u,v) = A(u) + B(v) + C(u+v)` lies in
the hull (Lemma 4.29).  Then either `F = 0` (`q² - T = 0`) or `q² - T ≥ 4q`,
i.e. `wt(F) ≥ 2q`.  Hence `d(Hull(C_RCD(m))) ≥ 2q` for `m ≥ 3`. -/
theorem thm431_lower_bound [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (α β γ f g h : G → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2) :
    (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) = 0 ∨
      4 * (Fintype.card G : ℤ)
        ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
          - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have hf1 : ∀ u, f u = 1 ∨ f u = -1 := by
    intro u
    rw [hfα u]
    rcases hα u with a | a <;> rw [a] <;> norm_num
  have hg1 : ∀ v, g v = 1 ∨ g v = -1 := by
    intro v
    rw [hgβ v]
    rcases hβ v with a | a <;> rw [a] <;> norm_num
  have hh1 : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) α f hα hfα with
    hfs | ⟨⟨ε1, s1, hε1, hf'⟩, pa⟩ | ⟨⟨ε1, s1, x, hε1, hf'⟩, pa⟩
  · -- `f` is small
    right
    rw [T_swap12 f g h, T_swap23 hG g f h]
    exact thm431_small_coefficient χ hmul hcol (by omega) g h f hg1 hh1 hfs
  · -- `f` is a character
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · right
      rw [T_swap23 hG f g h]
      exact thm431_small_coefficient χ hmul hcol (by omega) f h g hf1 hh1 hgs
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · right
        exact thm431_small_coefficient χ hmul hcol (by omega) f g h hf1 hg1 hhs
      · -- three characters
        have e : ∑ u, ∑ v, f u * g v * h (u + v)
            = ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) :=
          Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
            rw [hf' u, hg' v, hh' (u + v)]))
        rw [e]
        exact thm431_three_characters χ hmul hrowo (by omega) ε1 ε2 ε3 hε1 hε2 hε3
          s1 s2 s3
      · exfalso
        omega
    · exfalso
      omega
  · -- `f` is a defect
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · right
      rw [T_swap23 hG f g h]
      exact thm431_small_coefficient χ hmul hcol (by omega) f h g hf1 hh1 hgs
    · exfalso
      omega
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · right
        exact thm431_small_coefficient χ hmul hcol (by omega) f g h hf1 hg1 hhs
      · exfalso
        omega
      · -- three defects
        right
        by_cases c : s1 = s3 ∧ s2 = s3
        · obtain ⟨c1, c2⟩ := c
          rw [c1] at hf'
          rw [c2] at hg'
          have hsq : ∀ u, χ s3 u ^ 2 = 1 := by
            intro u
            rcases hχ s3 u with b | b <;> rw [b] <;> norm_num
          have h3 := thm431_three_defects (χ s3) (hmul s3) hsq (by omega) ε1 ε2 ε3
            hε1 hε2 hε3 x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          linarith [h3, hq]
        · have h3 := thm431_three_defects_mixed χ hχ hmul hcol hrowo hq ε1 ε2 ε3
            hε1 hε2 hε3 s1 s2 s3 c x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          linarith [h3, hq]

/-! ## Theorem 4.31 for `F_2^m`, `m ≥ 3`, with no hypothesis

The character table `piChar` of `F_2^m`, its trivial character `χ_0` and the
divisibility `4 ∣ 2^m` discharge the hypotheses of `thm431_lower_bound`. -/

/-- **Theorem 4.31 (lower bound) for every `m ≥ 3`.**  Let `q = 2^m` and let
`α, β, γ` be the indicator functions of `A_1, B_1, C_1 ⊆ F_2^m` with
`|A_1| ≡ |B_1| ≡ |C_1| (mod 2)`, i.e. `F(u,v) = A(u) + B(v) + C(u+v)` is a word
of `Hull(C_RCD(m))`.  With `f = 1 - 2α`, `g = 1 - 2β`, `h = 1 - 2γ` and
`T = ∑ f(u) g(v) h(u+v) = q² - 2 wt(F)`: either `F = 0` or `wt(F) ≥ 2q`.
No hypothesis on characters is assumed. -/
theorem dyadic_hull_lower_bound (m : ℕ) (hm : 3 ≤ m)
    (α β γ f g h : (Fin m → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2) :
    (2 : ℤ) ^ m * (2 : ℤ) ^ m - ∑ u, ∑ v, f u * g v * h (u + v) = 0 ∨
      4 * (2 : ℤ) ^ m
        ≤ (2 : ℤ) ^ m * (2 : ℤ) ^ m - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h8 : (8 : ℤ) ≤ (2 : ℤ) ^ m :=
    calc (8 : ℤ) = (2 : ℤ) ^ 3 := by norm_num
      _ ≤ (2 : ℤ) ^ m := by
        exact_mod_cast Nat.pow_le_pow_right (show 0 < 2 by norm_num) hm
  obtain ⟨k, hk⟩ := pi_card_four m (by omega)
  have key := thm431_lower_bound (pi_add_self m) (piChar m) (piChar_pm m)
    (piChar_mul m)
    (fun u v => by
      rw [hcq]
      exact piChar_col m u v)
    (fun s s' => by
      rw [hcq]
      exact piChar_row m s s')
    (0 : Fin m → ZMod 2) (piChar_zero m) k hk
    (by
      rw [hcq]
      exact h8)
    α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc
  rw [hcq] at key
  exact key

/-! ## Theorem 4.31: the bound `2q` is attained by two parallel lines

The sum `R_{u1} + R_{u2}` of two rows corresponds to `A_1 = {u1, u2}`,
`B_1 = C_1 = ∅`: here `a = 2`, `b = c = 0` have the same parity, so the word
lies in the hull, and its weight is exactly `2q`. -/

omit [AddCommGroup G] in
/-- The indicator of a two-element set `{u1, u2}`, `u1 ≠ u2`, takes the values
`0` and `1`. -/
theorem two_ind_zero_or_one [DecidableEq G] (u1 u2 : G) (hne : u1 ≠ u2) (u : G) :
    (if u = u1 then (1 : ℤ) else 0) + (if u = u2 then 1 else 0) = 0 ∨
      (if u = u1 then (1 : ℤ) else 0) + (if u = u2 then 1 else 0) = 1 := by
  by_cases c1 : u = u1
  · have c2 : ¬ (u = u2) := fun c2 => hne (c1.symm.trans c2)
    have e1 : (if u = u1 then (1 : ℤ) else 0) = 1 := by simp [c1]
    have e2 : (if u = u2 then (1 : ℤ) else 0) = 0 := by simp [c2]
    right
    rw [e1, e2]
    norm_num
  · have e1 : (if u = u1 then (1 : ℤ) else 0) = 0 := by simp [c1]
    by_cases c2 : u = u2
    · have e2 : (if u = u2 then (1 : ℤ) else 0) = 1 := by simp [c2]
      right
      rw [e1, e2]
      norm_num
    · have e2 : (if u = u2 then (1 : ℤ) else 0) = 0 := by simp [c2]
      left
      rw [e1, e2]
      norm_num

/-- **Theorem 4.31 (the bound is attained).**  For `A_1 = {u1, u2}` and
`B_1 = C_1 = ∅` (so `g = h = 1`), `q² - T = 4q`: the sum of two parallel lines
is a word of weight exactly `2q`. -/
theorem two_rows_T [Fintype G] [DecidableEq G] (u1 u2 : G) (α f g h : G → ℤ)
    (hα : ∀ u, α u = (if u = u1 then 1 else 0) + (if u = u2 then 1 else 0))
    (hf : ∀ u, f u = 1 - 2 * α u) (hg : ∀ v, g v = 1) (hh : ∀ w, h w = 1) :
    (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) = 4 * (Fintype.card G : ℤ) := by
  have sα : ∑ u, α u = 2 := by
    rw [Finset.sum_congr rfl (fun u _ => hα u), Finset.sum_add_distrib]
    simp
  have sf : ∑ u, f u = (Fintype.card G : ℤ) - 4 := by
    rw [Finset.sum_congr rfl (fun u _ => hf u), Finset.sum_sub_distrib,
      ← Finset.mul_sum, sα]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    norm_num
  have e : ∀ u, ∑ v, f u * g v * h (u + v) = (Fintype.card G : ℤ) * f u := by
    intro u
    have e' : ∀ v, f u * g v * h (u + v) = f u := fun v => by
      rw [hg v, hh (u + v), mul_one, mul_one]
    rw [Finset.sum_congr rfl (fun v _ => e' v)]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [Finset.sum_congr rfl (fun u _ => e u), ← Finset.mul_sum, sf]
  ring

/-! ## Lemma 4.29 in one statement, and Proposition 4.30 for any Latin square -/

omit [AddCommGroup G] in
/-- **Lemma 4.29 (hull criterion).**  Let `L` be a Latin square of even order
`q = 2k`, in characteristic `2`, and `F(u,v) = A(u) + B(v) + C(L(u,v))` a word
of `C_L^⊥`.  Then `F` is orthogonal to every row, every column and every symbol
class, i.e. `F ∈ C_L` and hence `F ∈ Hull(C_L)`, if and only if
`∑ A = ∑ B = ∑ C`, i.e. `|A_1| ≡ |B_1| ≡ |C_1| (mod 2)`.  (`u0` is any element
of `G`; it is only used to know that `G` is nonempty.) -/
theorem lemma429 [Fintype G] [DecidableEq G] (h2 : (2 : K) = 0) (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    ((∀ u, ∑ v, (A u + B v + C (L u v)) = 0) ∧
      (∀ v, ∑ u, (A u + B v + C (L u v)) = 0) ∧
      (∀ t, ∑ u, ∑ v, (A u * (if L u v = t then 1 else 0)
          + B v * (if L u v = t then 1 else 0)
          + C (L u v) * (if L u v = t then 1 else 0)) = 0))
      ↔ (∑ u, A u = ∑ v, B v ∧ ∑ v, B v = ∑ t, C t) := by
  constructor
  · rintro ⟨hr, hc, hs⟩
    have r := hr u0
    rw [row_sum_even h2 L hrow A B C u0 k hk] at r
    have c := hc u0
    rw [col_sum_even h2 L hcol A B C u0 k hk] at c
    have s' := hs u0
    rw [symbol_sum_even h2 L hrow hcol A B C u0 k hk] at s'
    exact (hull_parity_criterion h2 (∑ u, A u) (∑ v, B v) (∑ t, C t)).mp ⟨r, c, s'⟩
  · intro h
    obtain ⟨r, c, s'⟩ :=
      (hull_parity_criterion h2 (∑ u, A u) (∑ v, B v) (∑ t, C t)).mpr h
    refine ⟨fun u => ?_, fun v => ?_, fun t => ?_⟩
    · rw [row_sum_even h2 L hrow A B C u k hk]
      exact r
    · rw [col_sum_even h2 L hcol A B C v k hk]
      exact c
    · rw [symbol_sum_even h2 L hrow hcol A B C t k hk]
      exact s'

omit [AddCommGroup G] in
/-- **Remark 4.39 / Proposition 4.30 (three lines).**  For any Latin square `L`
of order `q`, the word `R_x + C_y + T_w` has weight `3q - 6` if the three lines
are not concurrent (`L x y ≠ w`) and `3q - 2` if they are. -/
theorem three_lines_weight [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (x y w : G)
    (α β γ : G → ℤ) (hα : ∀ u, α u = if u = x then 1 else 0)
    (hβ : ∀ v, β v = if v = y then 1 else 0)
    (hγ : ∀ t, γ t = if t = w then 1 else 0) :
    ∑ u, ∑ v, (α u + β v + γ (L u v)) % 2
      = 3 * (Fintype.card G : ℤ) - 6 + 4 * (if L x y = w then 1 else 0) := by
  have a01 : ∀ u, α u = 0 ∨ α u = 1 := by
    intro u
    rw [hα u]
    by_cases c : u = x
    · right
      simp [c]
    · left
      simp [c]
  have b01 : ∀ v, β v = 0 ∨ β v = 1 := by
    intro v
    rw [hβ v]
    by_cases c : v = y
    · right
      simp [c]
    · left
      simp [c]
  have c01 : ∀ t, γ t = 0 ∨ γ t = 1 := by
    intro t
    rw [hγ t]
    by_cases c : t = w
    · right
      simp [c]
    · left
      simp [c]
  have sa : ∑ u, α u = 1 := by
    rw [Finset.sum_congr rfl (fun u _ => hα u)]
    simp
  have sb : ∑ v, β v = 1 := by
    rw [Finset.sum_congr rfl (fun v _ => hβ v)]
    simp
  have sc : ∑ t, γ t = 1 := by
    rw [Finset.sum_congr rfl (fun t _ => hγ t)]
    simp
  have sz : ∑ u, ∑ v, α u * β v * γ (L u v) = if L x y = w then 1 else 0 :=
    calc ∑ u, ∑ v, α u * β v * γ (L u v)
        = ∑ v, α x * β v * γ (L x v) :=
          Finset.sum_eq_single x
            (fun u _ hu => Finset.sum_eq_zero (fun v _ => by
              rw [hα u]
              simp [hu]))
            (fun hn => absurd (Finset.mem_univ x) hn)
      _ = α x * β y * γ (L x y) :=
          Finset.sum_eq_single y
            (fun v _ hv => by
              rw [hβ v]
              simp [hv])
            (fun hn => absurd (Finset.mem_univ y) hn)
      _ = if L x y = w then 1 else 0 := by
          rw [hα x, hβ y, hγ (L x y)]
          simp
  rw [weight_formula L hrow hcol α β γ a01 b01 c01, sa, sb, sc, sz]
  ring

omit [AddCommGroup G] in
/-- **Proposition 4.30 (two parallel lines).**  For any Latin square `L` of
order `q`, the sum `R_{u1} + R_{u2}` of two distinct rows has weight `2q`.
(Here `a = 2`, `b = c = 0`, so for `q` even this word lies in `Hull(C_L)` by
`lemma429`.)  Together with `three_lines_weight` this is the upper bound
`d(Hull(C_L)) ≤ min {2q, 3q - 6}`. -/
theorem two_rows_weight [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (u1 u2 : G) (hne : u1 ≠ u2)
    (α β γ : G → ℤ)
    (hα : ∀ u, α u = (if u = u1 then 1 else 0) + (if u = u2 then 1 else 0))
    (hβ : ∀ v, β v = 0) (hγ : ∀ t, γ t = 0) :
    ∑ u, ∑ v, (α u + β v + γ (L u v)) % 2 = 2 * (Fintype.card G : ℤ) := by
  have a01 : ∀ u, α u = 0 ∨ α u = 1 := by
    intro u
    rw [hα u]
    exact two_ind_zero_or_one u1 u2 hne u
  have sa : ∑ u, α u = 2 := by
    rw [Finset.sum_congr rfl (fun u _ => hα u), Finset.sum_add_distrib]
    simp
  have sb : ∑ v, β v = 0 := Finset.sum_eq_zero (fun v _ => hβ v)
  have sc : ∑ t, γ t = 0 := Finset.sum_eq_zero (fun t _ => hγ t)
  have sz : ∑ u, ∑ v, α u * β v * γ (L u v) = 0 :=
    Finset.sum_eq_zero (fun u _ => Finset.sum_eq_zero (fun v _ => by
      rw [hβ v]
      ring))
  rw [weight_formula L hrow hcol α β γ a01 (fun v => Or.inl (hβ v))
    (fun t => Or.inl (hγ t)), sa, sb, sc, sz]
  ring

/-! ## Theorem 4.15, completed: `d(C_L) ≥ 4`, and weight `4` means intercalate

A codeword of `C_L` is a function `x : G → G → F_2` all of whose row sums,
column sums and symbol-class sums vanish.  The symbol checks are written in the
equivalent form `∑_{(u,v)} x(u,v) C(L(u,v)) = 0` for every `C : G → F_2`. -/

/-- A finite set containing four distinct elements has at least four elements. -/
theorem four_le_card {α : Type*} (s : Finset α) (a b c d : α)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hcd : c ≠ d) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s) :
    4 ≤ s.card := by
  classical
  have hsub : ({a, b, c, d} : Finset α) ⊆ s := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with h | h | h | h <;> rw [h] <;> assumption
  have n1 : a ∉ ({b, c, d} : Finset α) := by simp [hab, hac, had]
  have n2 : b ∉ ({c, d} : Finset α) := by simp [hbc, hbd]
  have hcard : ({a, b, c, d} : Finset α).card = 2 + 1 + 1 := by
    rw [Finset.card_insert_of_notMem n1, Finset.card_insert_of_notMem n2,
      Finset.card_pair hcd]
  have hle := Finset.card_le_card hsub
  omega

/-- A sum over a set with at most four elements, four of which are known. -/
theorem sum_four {α M : Type*} [AddCommMonoid M] (s : Finset α) (a b c d : α)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hcd : c ≠ d) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s)
    (hcard : s.card ≤ 4) (f : α → M) :
    ∑ i ∈ s, f i = f a + f b + f c + f d := by
  classical
  have hsub : ({a, b, c, d} : Finset α) ⊆ s := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with h | h | h | h <;> rw [h] <;> assumption
  have n1 : a ∉ ({b, c, d} : Finset α) := by simp [hab, hac, had]
  have n2 : b ∉ ({c, d} : Finset α) := by simp [hbc, hbd]
  have hcard4 : ({a, b, c, d} : Finset α).card = 2 + 1 + 1 := by
    rw [Finset.card_insert_of_notMem n1, Finset.card_insert_of_notMem n2,
      Finset.card_pair hcd]
  have heq : ({a, b, c, d} : Finset α) = s :=
    Finset.eq_of_subset_of_card_le hsub (by
      rw [hcard4]
      omega)
  rw [← heq, Finset.sum_insert n1, Finset.sum_insert n2, Finset.sum_pair hcd]
  simp only [add_assoc]

omit [AddCommGroup G] in
/-- **Theorem 4.15 (`d(C_L) ≥ 4`).**  A nonzero function with all row sums and
all column sums zero has at least four nonzero entries.  (Only the row and
column checks are used, so this holds for `C_RC` as well.) -/
theorem codeword_weight_ge_four [Fintype G] [DecidableEq K]
    (x : G → G → K) (hrow : ∀ u, ∑ v, x u v = 0) (hcol : ∀ v, ∑ u, x u v = 0)
    (u v : G) (huv : x u v ≠ 0) :
    4 ≤ (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0)).card := by
  classical
  obtain ⟨v', hv', hxv'⟩ := line_second_cell (fun c => x u c) (hrow u) v huv
  obtain ⟨u', hu', hxu'⟩ := line_second_cell (fun r => x r v) (hcol v) u huv
  obtain ⟨w, hw, hxw⟩ := line_second_cell (fun c => x u' c) (hrow u') v hxu'
  have m : ∀ r c : G, x r c ≠ 0 →
      (r, c) ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0) :=
    fun r c h => Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩
  exact four_le_card
    (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0))
    (u, v) (u, v') (u', v) (u', w)
    (pair_ne_of_snd u u (Ne.symm hv'))
    (pair_ne_of_fst v v (Ne.symm hu'))
    (pair_ne_of_fst v w (Ne.symm hu'))
    (pair_ne_of_fst v' v (Ne.symm hu'))
    (pair_ne_of_fst v' w (Ne.symm hu'))
    (pair_ne_of_snd u' u' (Ne.symm hw))
    (m u v huv) (m u v' hxv') (m u' v hxu') (m u' w hxw)

omit [AddCommGroup G] in
/-- **Theorem 4.15 (converse).**  Let `L` be a Latin square and `x` a codeword
of `C_L` over `F_2` of weight at most `4` with `x u v ≠ 0`.  Then the support
of `x` is an intercalate: there are a second row `u'` and a second column `v'`
with `L u v = L u' v'` and `L u v' = L u' v`.  Together with
`codeword_weight_ge_four` and `intercalate_orthogonal` this is Theorem 4.15:
`d(C_L) ≥ 4`, with equality if and only if `L` contains an intercalate, and
the words of weight `4` are exactly the intercalates. -/
theorem weight_four_intercalate [Fintype G] (L : G → G → G)
    (hrowL : ∀ u v v', L u v = L u v' → v = v')
    (hcolL : ∀ v u u', L u v = L u' v → u = u')
    (x : G → G → ZMod 2) (hrow : ∀ u, ∑ v, x u v = 0) (hcol : ∀ v, ∑ u, x u v = 0)
    (hsym : ∀ C : G → ZMod 2, ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2) = 0)
    (u v : G) (huv : x u v ≠ 0)
    (hcard : (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0)).card ≤ 4) :
    ∃ u' v', u' ≠ u ∧ v' ≠ v ∧ L u v = L u' v' ∧ L u v' = L u' v := by
  classical
  obtain ⟨u', v', hu', hv', h2', h3', h4'⟩ :=
    weight_four_rectangle x hrow hcol u v huv hcard
  have one : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
  have m : ∀ r c : G, x r c ≠ 0 →
      (r, c) ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0) :=
    fun r c h => Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩
  have key : ∀ C : G → ZMod 2,
      C (L u v) + C (L u v') + C (L u' v) + C (L u' v') = 0 := by
    intro C
    have hs := hsym C
    have hfil : ∑ p ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0),
          x p.1 p.2 * C (L p.1 p.2)
        = ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2) :=
      Finset.sum_filter_of_ne (fun p _ hp => left_ne_zero_of_mul hp)
    have h4 : ∑ p ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0),
          x p.1 p.2 * C (L p.1 p.2)
        = x u v * C (L u v) + x u v' * C (L u v') + x u' v * C (L u' v)
          + x u' v' * C (L u' v') :=
      sum_four (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0))
        (u, v) (u, v') (u', v) (u', v')
        (pair_ne_of_snd u u (Ne.symm hv'))
        (pair_ne_of_fst v v (Ne.symm hu'))
        (pair_ne_of_fst v v' (Ne.symm hu'))
        (pair_ne_of_fst v' v (Ne.symm hu'))
        (pair_ne_of_fst v' v' (Ne.symm hu'))
        (pair_ne_of_snd u' u' (Ne.symm hv'))
        (m u v huv) (m u v' h2') (m u' v h3') (m u' v' h4') hcard
        (fun p : G × G => x p.1 p.2 * C (L p.1 p.2))
    rw [hfil, hs] at h4
    rw [one _ huv, one _ h2', one _ h3', one _ h4', one_mul, one_mul, one_mul,
      one_mul] at h4
    exact h4.symm
  have h12 : L u v ≠ L u v' := fun e => hv' (hrowL u v v' e).symm
  have h13 : L u v ≠ L u' v := fun e => hu' (hcolL v u u' e).symm
  exact ⟨u', v', hu', hv',
    rectangle_pairs_off (L u v) (L u v') (L u' v) (L u' v') h12 h13 key⟩

/-! ## Theorem 4.15, forward direction in check form

The indicator of the rectangle on the rows `u, u'` and the columns `v, v'` is
`x(r,c) = (1_u(r) + 1_{u'}(r)) (1_v(c) + 1_{v'}(c))`.  If the rectangle is an
intercalate, `x` satisfies all row, column and symbol checks: `x ∈ C_L`. -/

omit [AddCommGroup G] in
/-- `∑_r (1_u(r) + 1_{u'}(r)) F(r) = F(u) + F(u')`. -/
theorem sum_two_ind [Fintype G] [DecidableEq G] (u u' : G) (F : G → K) :
    ∑ r, ((if r = u then (1 : K) else 0) + (if r = u' then 1 else 0)) * F r
      = F u + F u' := by
  have e : ∀ r, ((if r = u then (1 : K) else 0) + (if r = u' then 1 else 0)) * F r
      = (if r = u then (1 : K) else 0) * F r + (if r = u' then (1 : K) else 0) * F r :=
    fun r => add_mul _ _ _
  have p1 : ∑ r, (if r = u then (1 : K) else 0) * F r = F u := by simp
  have p2 : ∑ r, (if r = u' then (1 : K) else 0) * F r = F u' := by simp
  rw [Finset.sum_congr rfl (fun r _ => e r), Finset.sum_add_distrib, p1, p2]

omit [AddCommGroup G] in
/-- **Theorem 4.15 (an intercalate is a codeword of `C_L`).**  Let the rows
`u, u'` and the columns `v, v'` of a Latin square `L` form an intercalate.
Then the indicator `x` of these four cells has all row sums, all column sums
and all symbol checks equal to zero over `F_2`.  With
`codeword_weight_ge_four` and `weight_four_intercalate` this gives Theorem 4.15
in both directions: the words of weight `4` of `C_L` are exactly the
intercalates of `L`. -/
theorem intercalate_codeword [Fintype G] [DecidableEq G] (L : G → G → G)
    (u u' v v' : G) (e1 : L u v = L u' v') (e2 : L u v' = L u' v)
    (x : G → G → ZMod 2)
    (hx : ∀ r c, x r c
      = ((if r = u then 1 else 0) + (if r = u' then 1 else 0))
        * ((if c = v then 1 else 0) + (if c = v' then 1 else 0))) :
    (∀ r, ∑ c, x r c = 0) ∧ (∀ c, ∑ r, x r c = 0) ∧
      (∀ C : G → ZMod 2, ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2) = 0) := by
  have two0 : (1 : ZMod 2) + 1 = 0 := by decide
  have sκ : ∑ c : G, ((if c = v then (1 : ZMod 2) else 0) + (if c = v' then 1 else 0))
      = 0 := by
    rw [Finset.sum_add_distrib, ind_sum, ind_sum]
    exact two0
  have sρ : ∑ r : G, ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
      = 0 := by
    rw [Finset.sum_add_distrib, ind_sum, ind_sum]
    exact two0
  refine ⟨fun r => ?_, fun c => ?_, fun C => ?_⟩
  · rw [Finset.sum_congr rfl (fun c _ => hx r c), ← Finset.mul_sum, sκ, mul_zero]
  · rw [Finset.sum_congr rfl (fun r _ => hx r c), ← Finset.sum_mul, sρ, zero_mul]
  · have e0 : ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2)
        = ∑ r, ∑ c, x r c * C (L r c) :=
      Fintype.sum_prod_type (fun p : G × G => x p.1 p.2 * C (L p.1 p.2))
    have e3 : ∀ r, ∑ c, x r c * C (L r c)
        = ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
          * (C (L r v) + C (L r v')) := by
      intro r
      have e : ∀ c, x r c * C (L r c)
          = ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
            * (((if c = v then (1 : ZMod 2) else 0) + (if c = v' then 1 else 0))
              * C (L r c)) := fun c => by
        rw [hx r c]
        ring
      have e4 : ∑ c, ((if c = v then (1 : ZMod 2) else 0) + (if c = v' then 1 else 0))
            * C (L r c)
          = C (L r v) + C (L r v') := sum_two_ind v v' (fun c => C (L r c))
      rw [Finset.sum_congr rfl (fun c _ => e c), ← Finset.mul_sum, e4]
    have e5 : ∑ r, ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
          * (C (L r v) + C (L r v'))
        = (C (L u v) + C (L u v')) + (C (L u' v) + C (L u' v')) :=
      sum_two_ind u u' (fun r => C (L r v) + C (L r v'))
    rw [e0, Finset.sum_congr rfl (fun r _ => e3 r), e5, e1, e2]
    linear_combination (C (L u' v') + C (L u' v)) * two_eq_zero_zmod2

/-! ## Theorem 3.2 (minimum weight words of `C_RC`)

For `C_RC` the same argument applies with the symbol checks removed: a nonzero
word has weight at least `4` (`codeword_weight_ge_four`), and every rectangle
is a codeword. -/

omit [AddCommGroup G] in
/-- Every rectangle is a codeword of `C_RC`: its indicator has all row sums and
all column sums equal to zero over `F_2`.  Hence `d(C_RC) = 4`. -/
theorem rectangle_codeword_rc [Fintype G] [DecidableEq G] (u u' v v' : G)
    (x : G → G → ZMod 2)
    (hx : ∀ r c, x r c
      = ((if r = u then 1 else 0) + (if r = u' then 1 else 0))
        * ((if c = v then 1 else 0) + (if c = v' then 1 else 0))) :
    (∀ r, ∑ c, x r c = 0) ∧ (∀ c, ∑ r, x r c = 0) := by
  have two0 : (1 : ZMod 2) + 1 = 0 := by decide
  have sκ : ∑ c : G, ((if c = v then (1 : ZMod 2) else 0) + (if c = v' then 1 else 0))
      = 0 := by
    rw [Finset.sum_add_distrib, ind_sum, ind_sum]
    exact two0
  have sρ : ∑ r : G, ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
      = 0 := by
    rw [Finset.sum_add_distrib, ind_sum, ind_sum]
    exact two0
  refine ⟨fun r => ?_, fun c => ?_⟩
  · rw [Finset.sum_congr rfl (fun c _ => hx r c), ← Finset.mul_sum, sκ, mul_zero]
  · rw [Finset.sum_congr rfl (fun r _ => hx r c), ← Finset.sum_mul, sρ, zero_mul]

/-! ## Theorem 4.31: the words of weight `2q` (first step, `q ≥ 16`)

Equality `T = q (q - 4)` in `thm431_small_coefficient` is equality in Step 1
with the bound `c = q - 4`.  As in Step 3 of Theorem 4.24, it forces
`|ĥ(s)| = c` on the support of `f̂`; by Parseval this support has
`n ≤ q² / c²` points.  For `q ≥ 16` we have `q² < 2 (q - 4)²`, so `n = 1` and
`f` is `±` a character.  (For `q = 8` this count only gives `n ≤ 4`.) -/

/-- Step 3 of Theorem 4.24 with a general bound `c` on `|ĥ|`: if `q² < 2 c²`
and equality `∑ f̂ ĝ ĥ = c q²` holds, then `f̂(s0)² = q²` for some `s0`. -/
theorem walsh_step3_gen {S : Type*} [Fintype S] (f g h : S → ℝ) (q c : ℝ)
    (hq : 0 < q) (hc : 0 < c) (hcq : q ^ 2 < 2 * c ^ 2)
    (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hhP : ∑ s, h s ^ 2 = q ^ 2) (hh : ∀ s, |h s| ≤ c)
    (heq : ∑ s, f s * g s * h s = c * q ^ 2) :
    ∃ s0, f s0 ^ 2 = q ^ 2 := by
  classical
  have e : ∑ s, c * (f s ^ 2 + g s ^ 2) / 2
      = c * (∑ s, f s ^ 2 + ∑ s, g s ^ 2) / 2 := by
    rw [← Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_div]
  have hle : ∀ s ∈ (Finset.univ : Finset S),
      f s * g s * h s ≤ c * (f s ^ 2 + g s ^ 2) / 2 :=
    fun s _ => triple_bound (f s) (g s) (h s) c
      (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2
  have hsum : ∑ s, f s * g s * h s = ∑ s, c * (f s ^ 2 + g s ^ 2) / 2 := by
    rw [heq, e, hf, hg]
    ring
  have ht : ∀ s, f s * g s * h s = c * (f s ^ 2 + g s ^ 2) / 2 :=
    fun s => (Finset.sum_eq_sum_iff_of_le hle).mp hsum s (Finset.mem_univ s)
  have hdef : ∀ s, f s ≠ 0 → h s ^ 2 = c ^ 2 :=
    fun s => (triple_bound_eq (f s) (g s) (h s) c hc
      (abs_le.mp (hh s)).1 (abs_le.mp (hh s)).2 (ht s)).2
  have h1' : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2
      = ∑ _s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), c ^ 2 :=
    Finset.sum_congr rfl (fun s hs => hdef s (Finset.mem_filter.mp hs).2)
  have h1 : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2
      = ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * c ^ 2 := by
    rw [h1', Finset.sum_const, nsmul_eq_mul]
  have h2 : ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2 ≤ ∑ s, h s ^ 2 :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
      (fun i _ _ => sq_nonneg _)
  have hN : ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * c ^ 2 ≤ q ^ 2 :=
    calc ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * c ^ 2
        = ∑ s ∈ (Finset.univ.filter (fun s => f s ≠ 0)), h s ^ 2 := h1.symm
      _ ≤ ∑ s, h s ^ 2 := h2
      _ = q ^ 2 := hhP
  have hcard : (Finset.univ.filter (fun s => f s ≠ 0)).card ≤ 1 := by
    by_contra hn
    have hn2 : 2 ≤ (Finset.univ.filter (fun s => f s ≠ 0)).card := by omega
    have hn2' : (2 : ℝ) ≤ ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) := by
      exact_mod_cast hn2
    have h3 : 2 * c ^ 2
        ≤ ((Finset.univ.filter (fun s => f s ≠ 0)).card : ℝ) * c ^ 2 :=
      mul_le_mul_of_nonneg_right hn2' (sq_nonneg _)
    linarith
  have hex : ∃ s0, f s0 ≠ 0 := by
    by_contra hno
    push Not at hno
    have h0 : ∑ s, f s ^ 2 = 0 :=
      Finset.sum_eq_zero (fun s _ => by simp [hno s])
    have hpos : 0 < q ^ 2 := pow_pos hq 2
    linarith
  obtain ⟨s0, hs0⟩ := hex
  refine ⟨s0, ?_⟩
  have hother : ∀ s, s ≠ s0 → f s = 0 := by
    intro s hs
    by_contra hfs
    exact hs (Finset.card_le_one.mp hcard s
      (Finset.mem_filter.mpr ⟨Finset.mem_univ s, hfs⟩) s0
      (Finset.mem_filter.mpr ⟨Finset.mem_univ s0, hs0⟩))
  have hsingle : ∑ s, f s ^ 2 = f s0 ^ 2 :=
    Finset.sum_eq_single s0 (fun s _ hs => by simp [hother s hs])
      (fun hn => absurd (Finset.mem_univ s0) hn)
  rw [← hsingle]
  exact hf

/-- `walsh_step3_gen` for integer-valued Walsh transforms. -/
theorem step3_gen_int {S : Type*} [Fintype S] (f g h : S → ℤ) (q c : ℤ)
    (hq : 0 < q) (hc : 0 < c) (hcq : q ^ 2 < 2 * c ^ 2)
    (hf : ∑ s, f s ^ 2 = q ^ 2) (hg : ∑ s, g s ^ 2 = q ^ 2)
    (hhP : ∑ s, h s ^ 2 = q ^ 2) (hh : ∀ s, |h s| ≤ c)
    (heq : ∑ s, f s * g s * h s = c * q ^ 2) :
    ∃ s0, f s0 ^ 2 = q ^ 2 := by
  have hq' : (0 : ℝ) < (q : ℝ) := by exact_mod_cast hq
  have hc' : (0 : ℝ) < (c : ℝ) := by exact_mod_cast hc
  have hcq' : (q : ℝ) ^ 2 < 2 * (c : ℝ) ^ 2 := by exact_mod_cast hcq
  have hf' : ∑ s, (f s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hf
  have hg' : ∑ s, (g s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hg
  have hhP' : ∑ s, (h s : ℝ) ^ 2 = (q : ℝ) ^ 2 := by exact_mod_cast hhP
  have hh' : ∀ s, |(h s : ℝ)| ≤ (c : ℝ) := by
    intro s
    exact_mod_cast hh s
  have heq' : ∑ s, (f s : ℝ) * (g s : ℝ) * (h s : ℝ) = (c : ℝ) * (q : ℝ) ^ 2 := by
    exact_mod_cast heq
  obtain ⟨s0, hs0⟩ := walsh_step3_gen (fun s => (f s : ℝ)) (fun s => (g s : ℝ))
    (fun s => (h s : ℝ)) (q : ℝ) (c : ℝ) hq' hc' hcq' hf' hg' hhP' hh' heq'
  have hs0' : (f s0 : ℝ) ^ 2 = (q : ℝ) ^ 2 := hs0
  exact ⟨s0, by exact_mod_cast hs0'⟩

/-- **Theorem 4.31, words of weight `2q` (first step).**  Let `q ≥ 16`, let
`f, g, h` be `±1`-valued with `|ĥ(s)| ≤ q - 4` for all `s`, and suppose
`T = q (q - 4)`, i.e. `wt(F) = 2q`.  Then `f = ± χ_{s0}` for some `s0`.
(By the symmetry `T_swap12` the same holds for `g`; so `f` and `g` are
characters, and the word is a sum of two parallel lines.) -/
theorem thm431_equality_character [Fintype G] [DecidableEq G] {S : Type*}
    [Fintype S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hq : (16 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ ε : ℤ, ∃ s0 : S, (ε = 1 ∨ ε = -1) ∧ ∀ u, f u = ε * χ s0 u := by
  have par : ∀ k : G → ℤ, (∀ u, k u = 1 ∨ k u = -1) →
      ∑ s, (∑ u, k u * χ s u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := by
    intro k hk
    have e : ∑ u, k u ^ 2 = ∑ _u : G, (1 : ℤ) :=
      Finset.sum_congr rfl (fun u _ => by
        rcases hk u with a | a <;> rw [a] <;> norm_num)
    rw [walsh_parseval χ (Fintype.card G : ℤ) hcol k, e]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    ring
  have htr := walsh_triple χ (Fintype.card G : ℤ) hmul hcol f g h
  have heq : ∑ s, (∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)
      = ((Fintype.card G : ℤ) - 4) * (Fintype.card G : ℤ) ^ 2 := by
    rw [htr, hT]
    ring
  have hcq : (Fintype.card G : ℤ) ^ 2 < 2 * ((Fintype.card G : ℤ) - 4) ^ 2 := by
    nlinarith [mul_nonneg (show (0 : ℤ) ≤ (Fintype.card G : ℤ) by omega)
      (show (0 : ℤ) ≤ (Fintype.card G : ℤ) - 16 by omega)]
  obtain ⟨s0, hs0⟩ := step3_gen_int (fun s => ∑ u, f u * χ s u)
    (fun s => ∑ v, g v * χ s v) (fun s => ∑ w, h w * χ s w) (Fintype.card G : ℤ)
    ((Fintype.card G : ℤ) - 4) (by omega) (by omega) hcq (par f hf) (par g hg)
    (par h hh) hh4 heq
  have hs0' : (∑ u, f u * χ s0 u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := hs0
  obtain ⟨ε, hε, hfe⟩ := character_of_sq f (χ s0) hf (hχ s0) hs0'
  exact ⟨ε, s0, hε, hfe⟩

/-! ## Theorem 4.31 (v5 of the paper): the words of weight `2q` for `q ≥ 16`

This follows the last part of the revised proof.  Let `h` be small and
`T = q (q - 4)`.  Then `f` and `g` are characters (`thm431_equality_character`
and the symmetry `T_swap12`), they belong to the same `s` (otherwise `T = 0`),
and `ε1 ε2 ĥ(s) = q - 4`, so `h` agrees with `ε1 ε2 χ_s` except at exactly two
points `w ≠ w'`.  Hence `(-1)^{F(u,v)} = -1` exactly when `u + v ∈ {w, w'}`:
the word is the sum of the two parallel diagonals `D_w` and `D_{w'}`. -/

/-- If a sum of `q` signs equals `q - 4`, exactly two signs are `-1`. -/
theorem pm_sum_two_defects {S : Type*} [Fintype S] (ε : S → ℤ)
    (hε : ∀ s, ε s = 1 ∨ ε s = -1)
    (h : ∑ s, ε s = (Fintype.card S : ℤ) - 4) :
    ∃ a b, a ≠ b ∧ ε a = -1 ∧ ε b = -1 ∧ ∀ s, s ≠ a → s ≠ b → ε s = 1 := by
  classical
  have h4 : ∑ s, (1 - ε s) = 4 := by
    rw [Finset.sum_sub_distrib, h]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    ring
  have hnn : ∀ s ∈ (Finset.univ : Finset S), 0 ≤ 1 - ε s := by
    intro s _
    rcases hε s with h1 | h1 <;> rw [h1] <;> norm_num
  have hex : ∃ a, ε a = -1 := by
    by_contra hno
    push Not at hno
    have hall : ∀ s, ε s = 1 := fun s => (hε s).resolve_right (hno s)
    have h0 : ∑ s, (1 - ε s) = 0 :=
      Finset.sum_eq_zero (fun s _ => by simp [hall s])
    linarith
  obtain ⟨a, ha⟩ := hex
  have hex2 : ∃ b, b ≠ a ∧ ε b = -1 := by
    by_contra hno
    push Not at hno
    have hs : ∑ s, (1 - ε s) = 1 - ε a :=
      Finset.sum_eq_single a
        (fun s _ hs => by
          have h1 : ε s = 1 := (hε s).resolve_right (hno s hs)
          linarith)
        (fun hn => absurd (Finset.mem_univ a) hn)
    rw [ha] at hs
    linarith
  obtain ⟨b, hba, hb⟩ := hex2
  refine ⟨a, b, Ne.symm hba, ha, hb, fun s hsa hsb => ?_⟩
  by_contra hne
  have hs1 : ε s = -1 := (hε s).resolve_left hne
  have hle : ∑ i ∈ ({s, a, b} : Finset S), (1 - ε i) ≤ ∑ i, (1 - ε i) :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      (fun i _ _ => hnn i (Finset.mem_univ i))
  have n1 : s ∉ ({a, b} : Finset S) := by simp [hsa, hsb]
  rw [Finset.sum_insert n1, Finset.sum_pair (Ne.symm hba), hs1, ha, hb, h4] at hle
  norm_num at hle

/-- **Theorem 4.31, the words of weight `2q` (`q ≥ 16`).**  Let `χ` be a
`±1`-valued character table of `G`, `q = |G| ≥ 16`, and let `f, g, h` be
`±1`-valued with `h` small (`|ĥ(s)| ≤ q - 4` for all `s`).  If
`T = q (q - 4)`, i.e. `wt(F) = 2q`, then there are `w ≠ w'` with
`(-1)^{F(u,v)} = f(u) g(v) h(u+v) = -1` exactly when `u + v ∈ {w, w'}`:
`F = 1_{D_w} + 1_{D_{w'}}` is the sum of two parallel dyadic diagonals.
(If `f` or `g` is the small function, the symmetries `T_swap12`, `T_swap23`
give two rows or two columns.)  (If `ite_eq_left`/`ite_eq_right` are not accepted by your
Mathlib version, replace `ite_eq_left c` by `by simp [c]`.) -/
theorem thm431_equality [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (16 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ w w' : G, w ≠ w' ∧
      ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1 := by
  -- `f` and `g` are characters
  obtain ⟨ε1, s1, hε1, hf'⟩ :=
    thm431_equality_character χ hχ hmul hcol hq f g h hf hg hh hh4 hT
  have hT2 : ∑ u, ∑ v, g u * f v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
    (T_swap12 f g h).symm.trans hT
  obtain ⟨ε2, s2, hε2, hg'⟩ :=
    thm431_equality_character χ hχ hmul hcol hq g f h hg hf hh hh4 hT2
  have hT' : ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
    refine Eq.trans (Finset.sum_congr rfl (fun u _ =>
      Finset.sum_congr rfl (fun v _ => ?_))) hT
    rw [hf' u, hg' v]
  have two := two_characters_T χ (Fintype.card G : ℤ) hmul hcol hrowo ε1 ε2 s1 s2 h
  -- the two characters coincide
  have c : s2 = s1 := by
    by_contra c
    have e : (if s2 = s1 then (Fintype.card G : ℤ) else 0) = 0 := ite_eq_right c
    rw [e, hT'] at two
    have hz : (Fintype.card G : ℤ)
        * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) = 0 := by
      rw [two]
      ring
    have hp : 0 < (Fintype.card G : ℤ)
        * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :=
      mul_pos (by omega) (mul_pos (by omega) (by omega))
    linarith
  have e : (if s2 = s1 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) :=
    ite_eq_left c
  rw [e, hT'] at two
  rw [c] at hg'
  have hqq : (Fintype.card G : ℤ) * (Fintype.card G : ℤ) ≠ 0 :=
    mul_ne_zero (by omega) (by omega)
  have hprod : ε1 * ε2 * (∑ t, h t * χ s1 t) = (Fintype.card G : ℤ) - 4 :=
    mul_left_cancel₀ hqq (by linear_combination (-1 : ℤ) * two)
  -- `h` has exactly two defects
  have hk01 : ∀ t, ε1 * ε2 * h t * χ s1 t = 1 ∨ ε1 * ε2 * h t * χ s1 t = -1 := by
    intro t
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hh t with d | d <;>
      rcases hχ s1 t with k | k <;> rw [a, b, d, k] <;> norm_num
  have hksum : ∑ t, ε1 * ε2 * h t * χ s1 t = (Fintype.card G : ℤ) - 4 := by
    rw [← hprod, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun t _ => by ring)
  obtain ⟨w, w', hww, hw, hw', hrest⟩ :=
    pm_sum_two_defects (fun t => ε1 * ε2 * h t * χ s1 t) hk01 hksum
  have hw1 : ε1 * ε2 * h w * χ s1 w = -1 := hw
  have hw2 : ε1 * ε2 * h w' * χ s1 w' = -1 := hw'
  have hk : ∀ t, ε1 * ε2 * h t * χ s1 t = if t = w ∨ t = w' then -1 else 1 := by
    intro t
    by_cases ct : t = w ∨ t = w'
    · have e1 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = -1 := ite_eq_left ct
      rw [e1]
      rcases ct with ct | ct
      · rw [ct]
        exact hw1
      · rw [ct]
        exact hw2
    · have e1 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = 1 := ite_eq_right ct
      rw [e1]
      exact hrest t (fun h1 => ct (Or.inl h1)) (fun h1 => ct (Or.inr h1))
  refine ⟨w, w', hww, fun u v => ?_⟩
  rw [← hk (u + v), hf' u, hg' v, hmul s1 u v]
  ring

/-! ## Theorem 4.31 (v5): the words of minimum weight, assembled (`q ≥ 16`)

As in the lower bound, the parity condition leaves three cases.  If all three
functions are characters then `T ∈ {0, ±q²}`, and if all three are defects then
`q² - T ≥ 2 (3q - 6) > 4q`; so `T = q (q - 4)` forces one of the functions to
be small, and `thm431_equality` applies after a permutation of `f, g, h`. -/

/-- If `f, g, h` are all `±` characters then `T ∈ {0, q², -q²}`. -/
theorem three_characters_values [Fintype G] {S : Type*} [DecidableEq S]
    (χ : S → G → ℤ) (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (ε1 ε2 ε3 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1)
    (hε3 : ε3 = 1 ∨ ε3 = -1) (s1 s2 s3 : S) :
    ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) = 0 ∨
      ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v))
        = (Fintype.card G : ℤ) * (Fintype.card G : ℤ) ∨
      ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v))
        = -((Fintype.card G : ℤ) * (Fintype.card G : ℤ)) := by
  have e : ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v))
      = ε1 * ε2 * ε3 * ∑ u, ∑ v, χ s1 u * χ s2 v * χ s3 (u + v) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun u _ => ?_)
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun v _ => by ring)
  have hδ : ε1 * ε2 * ε3 = 1 ∨ ε1 * ε2 * ε3 = -1 := by
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hε3 with c | c <;>
      rw [a, b, c] <;> norm_num
  rw [e, walsh_three_characters χ (Fintype.card G : ℤ) hmul hrowo s1 s2 s3]
  by_cases c1 : s1 = s3
  · by_cases c2 : s2 = s3
    · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c1]
      have e2 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) := by
        simp [c2]
      rw [e1, e2]
      rcases hδ with d | d
      · right
        left
        rw [d]
        ring
      · right
        right
        rw [d]
        ring
    · have e2 : (if s2 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c2]
      left
      rw [e2, mul_zero, mul_zero]
  · have e1 : (if s1 = s3 then (Fintype.card G : ℤ) else 0) = 0 := by simp [c1]
    left
    rw [e1, zero_mul, mul_zero]

/-- **Theorem 4.31 (the words of minimum weight, `q ≥ 16`).**  Let `G` be an
elementary abelian 2-group of order `q ≥ 16`, `4 ∣ q`, with a `±1`-valued
character table having a trivial character.  Let `α, β, γ` be the indicator
functions of `A_1, B_1, C_1` with `a ≡ b ≡ c (mod 2)` (the word lies in the
hull), and suppose `T = q (q - 4)`, i.e. `wt(F) = 2q`.  Then there are
`w ≠ w'` such that `(-1)^{F(u,v)} = -1` exactly on the two diagonals
`D_w, D_{w'}`, or exactly on the two columns `C_w, C_{w'}`, or exactly on the
two rows `R_w, R_{w'}`: the words of weight `2q` of the hull are the sums of two
parallel lines. -/
theorem thm431_classification [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (hq : (16 : ℤ) ≤ (Fintype.card G : ℤ))
    (α β γ f g h : G → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ w w' : G, w ≠ w' ∧
      ((∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  have hf1 : ∀ u, f u = 1 ∨ f u = -1 := by
    intro u
    rw [hfα u]
    rcases hα u with a | a <;> rw [a] <;> norm_num
  have hg1 : ∀ v, g v = 1 ∨ g v = -1 := by
    intro v
    rw [hgβ v]
    rcases hβ v with a | a <;> rw [a] <;> norm_num
  have hh1 : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  -- the three ways in which one function is small
  have small_h : (∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hhs
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_equality χ hχ hmul hcol hrowo hq f g h hf1 hg1 hh1 hhs hT
    exact ⟨w, w', hww, Or.inl hpt⟩
  have small_g : (∀ s, |∑ w, g w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hgs
    have hT3 : ∑ u, ∑ v, f u * h v * g (u + v)
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
      (T_swap23 hG f g h).symm.trans hT
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_equality χ hχ hmul hcol hrowo hq f h g hf1 hh1 hg1 hgs hT3
    refine ⟨w, w', hww, Or.inr (Or.inl (fun a b => ?_))⟩
    have hp := hpt a (a + b)
    have e : a + (a + b) = b := shear_label hG a b
    rw [e] at hp
    rw [← hp]
    ring
  have small_f : (∀ s, |∑ w, f w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hfs
    have hT3 : ∑ u, ∑ v, g u * h v * f (u + v)
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
      ((T_swap12 f g h).trans (T_swap23 hG g f h)).symm.trans hT
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_equality χ hχ hmul hcol hrowo hq g h f hg1 hh1 hf1 hfs hT3
    refine ⟨w, w', hww, Or.inr (Or.inr (fun a b => ?_))⟩
    have hp := hpt b (a + b)
    have e : b + (a + b) = a := by
      rw [add_comm a b]
      exact shear_label hG b a
    rw [e] at hp
    rw [← hp]
    ring
  have hpos : 0 < (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
    mul_pos (by omega) (by omega)
  have hpos2 : 0 < (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) :=
    mul_pos (by omega) (by omega)
  rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) α f hα hfα with
    hfs | ⟨⟨ε1, s1, hε1, hf'⟩, pa⟩ | ⟨⟨ε1, s1, x, hε1, hf'⟩, pa⟩
  · exact small_f hfs
  · -- `f` is a character
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · exact small_g hgs
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · exact small_h hhs
      · -- three characters: impossible, since `T ∈ {0, ±q²}`
        exfalso
        have e : ∑ u, ∑ v, f u * g v * h (u + v)
            = ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) :=
          Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
            rw [hf' u, hg' v, hh' (u + v)]))
        rw [e] at hT
        rcases three_characters_values χ hmul hrowo ε1 ε2 ε3 hε1 hε2 hε3 s1 s2 s3
          with v0 | v1 | v2
        · rw [v0] at hT
          linarith
        · rw [v1] at hT
          nlinarith [hT, hq]
        · rw [v2] at hT
          nlinarith [hT, hpos2]
      · exfalso
        omega
    · exfalso
      omega
  · -- `f` is a defect
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · exact small_g hgs
    · exfalso
      omega
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · exact small_h hhs
      · exfalso
        omega
      · -- three defects: impossible, since `q² - T ≥ 2 (3q - 6) > 4q`
        exfalso
        by_cases c : s1 = s3 ∧ s2 = s3
        · obtain ⟨c1, c2⟩ := c
          rw [c1] at hf'
          rw [c2] at hg'
          have hsq : ∀ u, χ s3 u ^ 2 = 1 := by
            intro u
            rcases hχ s3 u with b | b <;> rw [b] <;> norm_num
          have h3 := thm431_three_defects (χ s3) (hmul s3) hsq (by omega) ε1 ε2 ε3
            hε1 hε2 hε3 x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          rw [hT] at h3
          nlinarith [h3, hq]
        · have h3 := thm431_three_defects_mixed χ hχ hmul hcol hrowo (by omega)
            ε1 ε2 ε3 hε1 hε2 hε3 s1 s2 s3 c x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          rw [hT] at h3
          nlinarith [h3, hq]

/-- **Theorem 4.31 (the words of minimum weight) for every `m ≥ 4`**, with no
hypothesis on characters.  Let `q = 2^m`, let `α, β, γ` be the indicator
functions of `A_1, B_1, C_1 ⊆ F_2^m` with `|A_1| ≡ |B_1| ≡ |C_1| (mod 2)`, and
suppose `T = q (q - 4)`, i.e. the word of `Hull(C_RCD(m))` has weight `2q`.
Then it is the sum of two parallel dyadic diagonals, of two columns or of two
rows. -/
theorem dyadic_hull_min_words (m : ℕ) (hm : 4 ≤ m)
    (α β γ f g h : (Fin m → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v) = (2 : ℤ) ^ m * ((2 : ℤ) ^ m - 4)) :
    ∃ w w' : Fin m → ZMod 2, w ≠ w' ∧
      ((∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h16 : (16 : ℤ) ≤ (2 : ℤ) ^ m :=
    calc (16 : ℤ) = (2 : ℤ) ^ 4 := by norm_num
      _ ≤ (2 : ℤ) ^ m := by
        exact_mod_cast Nat.pow_le_pow_right (show 0 < 2 by norm_num) hm
  obtain ⟨k, hk⟩ := pi_card_four m (by omega)
  exact thm431_classification (pi_add_self m) (piChar m) (piChar_pm m) (piChar_mul m)
    (fun u v => by
      rw [hcq]
      exact piChar_col m u v)
    (fun s s' => by
      rw [hcq]
      exact piChar_row m s s')
    (0 : Fin m → ZMod 2) (piChar_zero m) k hk
    (by
      rw [hcq]
      exact h16)
    α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc
    (by
      rw [hcq]
      exact hT)

/-! ## Theorem 4.31 for `q = 4`: `d(Hull(C_RCD(2))) ≥ 6`

For `q = 4` no function is small (`|ĥ(s)| ≤ q - 4 = 0` for all `s` contradicts
Parseval), so a `±1` function with an even number of `-1` is `±` a character,
and one with an odd number of `-1` has `|ĥ(0)| = 2 = q - 2`, i.e. it is `±` the
trivial character with one reversed sign.  Hence a word of the hull is either
of the three-character type (`T ∈ {0, ±16}`) or `R_x + C_y + D_w` up to
complement (`16 - T ≥ 12`), and its weight is `0` or at least `6`.  This
replaces the direct computation quoted in the paper for `q = 4`. -/

omit [AddCommGroup G] in
/-- For `q = 4`, a `±1` function `h = 1 - 2γ` with `c = |C_1|` even is `±` a
character. -/
theorem char_of_even_four [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (h4 : (Fintype.card G : ℤ) = 4)
    (γ h : G → ℤ) (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (heven : (∑ w, γ w) % 2 = 0) :
    ∃ ε : ℤ, ∃ s : S, (ε = 1 ∨ ε = -1) ∧ ∀ w, h w = ε * χ s w := by
  rcases walsh_type χ hχ hrowo s00 h1 1 (by omega) (by omega) γ h hγ hhγ with
    hs | ⟨hc, _⟩ | ⟨_, po⟩
  · exfalso
    have hsq : ∀ w, h w ^ 2 = 1 := by
      intro w
      rw [hhγ w]
      rcases hγ w with a | a <;> rw [a] <;> norm_num
    have hz : ∀ s, ∑ w, h w * χ s w = 0 := by
      intro s
      have b := hs s
      have b0 : |∑ w, h w * χ s w| ≤ 0 := by omega
      exact abs_nonpos_iff.mp b0
    have hp := walsh_parseval χ (Fintype.card G : ℤ) hcol h
    have e0 : ∑ s, (∑ u, h u * χ s u) ^ 2 = 0 :=
      Finset.sum_eq_zero (fun s _ => by
        rw [hz s]
        norm_num)
    have e1 : ∑ u, h u ^ 2 = (Fintype.card G : ℤ) := by
      rw [Finset.sum_congr rfl (fun u _ => hsq u)]
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    have hqq : (Fintype.card G : ℤ) * (Fintype.card G : ℤ) = 16 := by
      rw [h4]
      norm_num
    rw [e0, e1] at hp
    linarith [hp, hqq]
  · exact hc
  · exfalso
    omega

omit [AddCommGroup G] in
/-- For `q = 4`, a `±1` function `h = 1 - 2γ` with `c = |C_1|` odd is `±` the
trivial character with the sign reversed at one point. -/
theorem odd_count_defect_four [Fintype G] [DecidableEq G] {S : Type*}
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (h4 : (Fintype.card G : ℤ) = 4)
    (γ h : G → ℤ) (hγ : ∀ w, γ w = 0 ∨ γ w = 1) (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hodd : (∑ w, γ w) % 2 = 1) :
    ∃ ε : ℤ, ∃ t : G, (ε = 1 ∨ ε = -1) ∧
      ∀ w, h w = ε * χ s00 w * (1 - 2 * (if w = t then 1 else 0)) := by
  have hh : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  have hεh : ∀ w, h w * χ s00 w = 1 ∨ h w * χ s00 w = -1 := by
    intro w
    rcases hh w with a | a <;> rcases hχ s00 w with b | b <;> rw [a, b] <;> norm_num
  have bh : |∑ w, h w * χ s00 w| ≤ (Fintype.card G : ℤ) ∧
      (∑ w, h w * χ s00 w) % 2 = (Fintype.card G : ℤ) % 2 :=
    pm_sum_bound (fun w => h w * χ s00 w) hεh
  obtain ⟨b1, _⟩ := bh
  have es : ∑ w, h w * χ s00 w = (Fintype.card G : ℤ) - 2 * ∑ w, γ w := by
    have e' : ∀ w, h w * χ s00 w = 1 - 2 * γ w := fun w => by
      rw [h1 w, mul_one, hhγ w]
    rw [Finset.sum_congr rfl (fun w _ => e' w), Finset.sum_sub_distrib,
      ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have hc : |∑ w, h w * χ s00 w| = (Fintype.card G : ℤ) - 2 := by
    rcases abs_cases (∑ w, h w * χ s00 w) with ⟨hx, hx'⟩ | ⟨hx, hx'⟩ <;> omega
  obtain ⟨ε, t, hε, hform⟩ := pm_abs_one_defect h (χ s00) hh (hχ s00) (by omega) hc
  refine ⟨ε, t, hε, fun w => ?_⟩
  rw [hform w]
  exact defect_as_indicator (ε * χ s00 w) w t

/-- **Theorem 4.31 for `q = 4`.**  Let `G` have order `4`, with a `±1`-valued
character table having a trivial character, and let `α, β, γ` be the indicator
functions of `A_1, B_1, C_1` with `a ≡ b ≡ c (mod 2)`.  Then `q² - T = 0` or
`q² - T ≥ 12`, i.e. the word of the hull is `0` or has weight at least `6`. -/
theorem thm431_order_four [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (h4 : (Fintype.card G : ℤ) = 4)
    (α β γ f g h : G → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2) :
    (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) = 0 ∨
      12 ≤ (Fintype.card G : ℤ) * (Fintype.card G : ℤ)
        - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have hqq : (Fintype.card G : ℤ) * (Fintype.card G : ℤ) = 16 := by
    rw [h4]
    norm_num
  rcases Int.emod_two_eq_zero_or_one (∑ w, γ w) with pc | pc
  · -- `a, b, c` even: three characters
    have pb : (∑ v, β v) % 2 = 0 := by omega
    have pa : (∑ u, α u) % 2 = 0 := by omega
    obtain ⟨ε1, s1, hε1, hf'⟩ :=
      char_of_even_four χ hχ hcol hrowo s00 h1 h4 α f hα hfα pa
    obtain ⟨ε2, s2, hε2, hg'⟩ :=
      char_of_even_four χ hχ hcol hrowo s00 h1 h4 β g hβ hgβ pb
    obtain ⟨ε3, s3, hε3, hh'⟩ :=
      char_of_even_four χ hχ hcol hrowo s00 h1 h4 γ h hγ hhγ pc
    have e : ∑ u, ∑ v, f u * g v * h (u + v)
        = ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) :=
      Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
        rw [hf' u, hg' v, hh' (u + v)]))
    rw [e]
    rcases three_characters_values χ hmul hrowo ε1 ε2 ε3 hε1 hε2 hε3 s1 s2 s3
      with v0 | v1 | v2
    · right
      rw [v0]
      linarith
    · left
      rw [v1]
      exact sub_self _
    · right
      rw [v2]
      linarith
  · -- `a, b, c` odd: three defects of the trivial character
    have pb : (∑ v, β v) % 2 = 1 := by omega
    have pa : (∑ u, α u) % 2 = 1 := by omega
    obtain ⟨ε1, x, hε1, hf'⟩ := odd_count_defect_four χ hχ s00 h1 h4 α f hα hfα pa
    obtain ⟨ε2, y, hε2, hg'⟩ := odd_count_defect_four χ hχ s00 h1 h4 β g hβ hgβ pb
    obtain ⟨ε3, w, hε3, hh'⟩ := odd_count_defect_four χ hχ s00 h1 h4 γ h hγ hhγ pc
    have hsq : ∀ u, χ s00 u ^ 2 = 1 := by
      intro u
      rw [h1 u]
      norm_num
    have h3 := thm431_three_defects (χ s00) (hmul s00) hsq (by omega) ε1 ε2 ε3
      hε1 hε2 hε3 x y w (fun u => if u = x then 1 else 0)
      (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
      f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
    right
    linarith [h3, h4]

/-- **Theorem 4.31 for `m = 2`**, with no hypothesis on characters: a word of
`Hull(C_RCD(2))` (here `q = 4`, `q² = 16`) is `0` or has weight at least `6`,
i.e. `16 - T = 0` or `16 - T ≥ 12`. -/
theorem dyadic_hull_order_four
    (α β γ f g h : (Fin 2 → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2) :
    16 - ∑ u, ∑ v, f u * g v * h (u + v) = 0 ∨
      12 ≤ 16 - ∑ u, ∑ v, f u * g v * h (u + v) := by
  have hcq : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ 2 := by
    rw [pi_card]
    norm_num
  have hc4 : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = 4 :=
    hcq.trans (by norm_num)
  have hqq : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ)
      * ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = 16 := by
    rw [hc4]
    norm_num
  have key := thm431_order_four (piChar 2) (piChar_pm 2) (piChar_mul 2)
    (fun u v => by
      rw [hcq]
      exact piChar_col 2 u v)
    (fun s s' => by
      rw [hcq]
      exact piChar_row 2 s s')
    (0 : Fin 2 → ZMod 2) (piChar_zero 2) hc4
    α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc
  rw [hqq] at key
  exact key

/-! ## Theorem 4.31 for `q = 8`: the words of weight `16` (no computation)

Let `q = 8`, let the word lie in the hull and let `T = q (q - 4) = 32`.  As
for `q ≥ 16`, one of `f, g, h` is small, say `|ĥ(s)| ≤ 4` for all `s`.  Then

  `8 T = ∑ f̂ ĝ ĥ ≤ ∑ 2 (f̂² + ĝ²) = 4 q² = 8 T`,

so `2 f̂(s) ĝ(s) ĥ(s) = 4 (f̂(s)² + ĝ(s)²)` for every `s`
(`small_equality_termwise`); hence `ĝ(s)² = f̂(s)²`, and `ĥ(s)² = 16` whenever
`f̂(s) ≠ 0` (`equality_point`).

* If `f` is `±χ_s`, then `ĝ(s)² = q²`, so `g = ±χ_s` and the word is the sum of
  two diagonals (`thm431_small_char`).
* If `f` is a character with one reversed sign, then `f̂(s) ≠ 0` for all `s`, so
  `∑ ĥ² = 16 q = 128 ≠ 64`, contradicting Parseval (`thm431_small_defect_eight`).
* If `f, g, h` are all small, then by symmetry `f̂, ĝ, ĥ ∈ {0, ±4}` have the same
  support and `f̂ ĝ ĥ > 0` on it (`three_small_point`).  But
  `∑_s f̂(s) = q f(0) = ±8` and `∑ f̂² = 64` force an odd number of negative
  coefficients, so the product of the signs of the `f̂(s)` is `-1`
  (`sign_prod_neg`), and likewise for `g` and `h`: the product of all the
  signs is `(-1)³ = -1`, whereas it is `+1` since `f̂ ĝ ĥ ≥ 0` termwise
  (`thm431_three_small_eight`).

Hence Theorem 4.31 holds for `m = 3` too: the words of weight `16` of the hull
of the I-Ching code `C_RCD(3)` are the sums of two parallel lines, without the
computer check of Example 4.32. -/

omit [AddCommGroup G] in
/-- Parseval for a `±1` function: `∑_s k̂(s)² = q²`. -/
theorem walsh_parseval_pm [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (χ : S → G → ℤ)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (k : G → ℤ) (hk : ∀ u, k u = 1 ∨ k u = -1) :
    ∑ s, (∑ u, k u * χ s u) ^ 2 = (Fintype.card G : ℤ) ^ 2 := by
  have e : ∑ u, k u ^ 2 = ∑ _u : G, (1 : ℤ) :=
    Finset.sum_congr rfl (fun u _ => by
      rcases hk u with a | a <;> rw [a] <;> norm_num)
  rw [walsh_parseval χ (Fintype.card G : ℤ) hcol k, e]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  ring

omit [AddCommGroup G] in
/-- A character table is square: `|S| q = q²`. -/
theorem table_card [Fintype G] [DecidableEq G] {S : Type*} [Fintype S] [DecidableEq S]
    (χ : S → G → ℤ)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0) :
    (Fintype.card S : ℤ) * (Fintype.card G : ℤ)
      = (Fintype.card G : ℤ) * (Fintype.card G : ℤ) := by
  have e1 : ∑ s, ∑ u, χ s u * χ s u = ∑ _s : S, (Fintype.card G : ℤ) :=
    Finset.sum_congr rfl (fun s _ => (hrowo s s).trans (by simp))
  have e2 : ∑ u, ∑ s, χ s u * χ s u = ∑ _u : G, (Fintype.card G : ℤ) :=
    Finset.sum_congr rfl (fun u _ => (hcol u u).trans (by simp))
  have e3 : ∑ s, ∑ u, χ s u * χ s u = ∑ u, ∑ s, χ s u * χ s u := Finset.sum_comm
  rw [e1, e2] at e3
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at e3
  linarith

/-- The sum of the Walsh coefficients: `∑_s f̂(s) = q f(0)`. -/
theorem walsh_coef_sum [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (f : G → ℤ) :
    ∑ s, ∑ u, f u * χ s u = f 0 * (Fintype.card G : ℤ) := by
  have h0 : ∀ s, χ s 0 = 1 := by
    intro s
    have e := hmul s 0 0
    rw [add_zero] at e
    rcases hχ s 0 with a | a
    · exact a
    · rw [a] at e
      norm_num at e
  have e : ∀ u, ∑ s, f u * χ s u
      = f u * (if u = 0 then (Fintype.card G : ℤ) else 0) := by
    intro u
    rw [← hcol u 0, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun s _ => by rw [h0 s, mul_one])
  rw [Finset.sum_comm, Finset.sum_congr rfl (fun u _ => e u)]
  simp

/-- **Equality in Step 1, termwise.**  If `|ĥ(s)| ≤ q - 4` for all `s` and
`T = q (q - 4)`, then `2 f̂(s) ĝ(s) ĥ(s) = (q - 4) (f̂(s)² + ĝ(s)²)` for every
`s`. -/
theorem small_equality_termwise [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (χ : S → G → ℤ)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∀ s, 2 * ((∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w))
      = ((Fintype.card G : ℤ) - 4) * ((∑ u, f u * χ s u) ^ 2 + (∑ v, g v * χ s v) ^ 2) := by
  have htr := walsh_triple χ (Fintype.card G : ℤ) hmul hcol f g h
  have hD0 : ∀ s ∈ (Finset.univ : Finset S),
      0 ≤ ((Fintype.card G : ℤ) - 4) * ((∑ u, f u * χ s u) ^ 2 + (∑ v, g v * χ s v) ^ 2)
        - 2 * ((∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w)) := by
    intro s _
    have b := triple_bound_int (∑ u, f u * χ s u) (∑ v, g v * χ s v) (∑ w, h w * χ s w)
      ((Fintype.card G : ℤ) - 4) (abs_le.mp (hh4 s)).1 (abs_le.mp (hh4 s)).2
    linarith
  have e1 : ∑ s, ((Fintype.card G : ℤ) - 4) * ((∑ u, f u * χ s u) ^ 2 + (∑ v, g v * χ s v) ^ 2)
      = ((Fintype.card G : ℤ) - 4) * ((Fintype.card G : ℤ) ^ 2 + (Fintype.card G : ℤ) ^ 2) := by
    rw [← Finset.mul_sum, Finset.sum_add_distrib, walsh_parseval_pm χ hcol f hf,
      walsh_parseval_pm χ hcol g hg]
  have e2 : ∑ s, 2 * ((∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w))
      = 2 * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4))) := by
    rw [← Finset.mul_sum, htr, hT]
  have hsum : ∑ s, (((Fintype.card G : ℤ) - 4) * ((∑ u, f u * χ s u) ^ 2 + (∑ v, g v * χ s v) ^ 2)
      - 2 * ((∑ u, f u * χ s u) * (∑ v, g v * χ s v) * (∑ w, h w * χ s w))) = 0 := by
    rw [Finset.sum_sub_distrib, e1, e2]
    ring
  intro s
  have b := (Finset.sum_eq_zero_iff_of_nonneg hD0).mp hsum s (Finset.mem_univ s)
  linarith

/-- Equality at one point: if `|z| ≤ c`, `2xyz = c (x² + y²)` and `x ≠ 0`, then
`z² = c²` and `y² = x²`. -/
theorem equality_point (x y z c : ℤ) (hc : 0 < c) (hz1 : -c ≤ z) (hz2 : z ≤ c)
    (e : 2 * (x * y * z) = c * (x ^ 2 + y ^ 2)) (hx : x ≠ 0) :
    z ^ 2 = c ^ 2 ∧ y ^ 2 = x ^ 2 := by
  rcases le_total 0 (x * y) with hxy | hxy
  · have e1 : x * y * z ≤ x * y * c := mul_le_mul_of_nonneg_left hz2 hxy
    have e2 : c * ((x - y) * (x - y)) ≤ 0 := by nlinarith [e1, e]
    have e3 : (x - y) * (x - y) ≤ 0 :=
      not_lt.mp (fun hn => by
        have hp := mul_pos hc hn
        linarith)
    have e4 : x - y = 0 := by
      by_contra hne
      have hp := mul_self_pos.mpr hne
      linarith
    have exy : y = x := by linarith
    rw [exy] at e
    have e5 : x * (x * (z - c)) = 0 := by nlinarith [e]
    have e6 : z = c := by
      rcases mul_eq_zero.mp e5 with h0 | h0
      · exact absurd h0 hx
      · rcases mul_eq_zero.mp h0 with h0 | h0
        · exact absurd h0 hx
        · linarith
    constructor
    · rw [e6]
    · rw [exy]
  · have e1 : x * y * z ≤ x * y * (-c) := mul_le_mul_of_nonpos_left hz1 hxy
    have e2 : c * ((x + y) * (x + y)) ≤ 0 := by nlinarith [e1, e]
    have e3 : (x + y) * (x + y) ≤ 0 :=
      not_lt.mp (fun hn => by
        have hp := mul_pos hc hn
        linarith)
    have e4 : x + y = 0 := by
      by_contra hne
      have hp := mul_self_pos.mpr hne
      linarith
    have exy : y = -x := by linarith
    rw [exy] at e
    have e5 : x * (x * (z + c)) = 0 := by nlinarith [e]
    have e6 : z = -c := by
      rcases mul_eq_zero.mp e5 with h0 | h0
      · exact absurd h0 hx
      · rcases mul_eq_zero.mp h0 with h0 | h0
        · exact absurd h0 hx
        · linarith
    constructor
    · rw [e6]
      ring
    · rw [exy]
      ring

/-- If `f = ε1 χ_{s1}` and `g = ε2 χ_{s2}` are `±` characters and `T = q (q - 4)`
(`q ≥ 8`), then the word is the sum of two diagonals.  (This is the second half
of the proof of `thm431_equality`, which does not need `q ≥ 16`.) -/
theorem two_diagonals_of_characters [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hh : ∀ w, h w = 1 ∨ h w = -1)
    (ε1 ε2 : ℤ) (hε1 : ε1 = 1 ∨ ε1 = -1) (hε2 : ε2 = 1 ∨ ε2 = -1) (s1 s2 : S)
    (hf' : ∀ u, f u = ε1 * χ s1 u) (hg' : ∀ v, g v = ε2 * χ s2 v)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ w w' : G, w ≠ w' ∧
      ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1 := by
  have hT' : ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
    refine Eq.trans (Finset.sum_congr rfl (fun u _ =>
      Finset.sum_congr rfl (fun v _ => ?_))) hT
    rw [hf' u, hg' v]
  have two := two_characters_T χ (Fintype.card G : ℤ) hmul hcol hrowo ε1 ε2 s1 s2 h
  -- the two characters coincide
  have c : s2 = s1 := by
    by_contra c
    have e : (if s2 = s1 then (Fintype.card G : ℤ) else 0) = 0 := ite_eq_right c
    rw [e, hT'] at two
    have hz : (Fintype.card G : ℤ)
        * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) = 0 := by
      rw [two]
      ring
    have hp : 0 < (Fintype.card G : ℤ)
        * ((Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :=
      mul_pos (by omega) (mul_pos (by omega) (by omega))
    linarith
  have e : (if s2 = s1 then (Fintype.card G : ℤ) else 0) = (Fintype.card G : ℤ) :=
    ite_eq_left c
  rw [e, hT'] at two
  rw [c] at hg'
  have hqq : (Fintype.card G : ℤ) * (Fintype.card G : ℤ) ≠ 0 :=
    mul_ne_zero (by omega) (by omega)
  have hprod : ε1 * ε2 * (∑ t, h t * χ s1 t) = (Fintype.card G : ℤ) - 4 :=
    mul_left_cancel₀ hqq (by linear_combination (-1 : ℤ) * two)
  -- `h` has exactly two defects
  have hk01 : ∀ t, ε1 * ε2 * h t * χ s1 t = 1 ∨ ε1 * ε2 * h t * χ s1 t = -1 := by
    intro t
    rcases hε1 with a | a <;> rcases hε2 with b | b <;> rcases hh t with d | d <;>
      rcases hχ s1 t with k | k <;> rw [a, b, d, k] <;> norm_num
  have hksum : ∑ t, ε1 * ε2 * h t * χ s1 t = (Fintype.card G : ℤ) - 4 := by
    rw [← hprod, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun t _ => by ring)
  obtain ⟨w, w', hww, hw, hw', hrest⟩ :=
    pm_sum_two_defects (fun t => ε1 * ε2 * h t * χ s1 t) hk01 hksum
  have hw1 : ε1 * ε2 * h w * χ s1 w = -1 := hw
  have hw2 : ε1 * ε2 * h w' * χ s1 w' = -1 := hw'
  have hk : ∀ t, ε1 * ε2 * h t * χ s1 t = if t = w ∨ t = w' then -1 else 1 := by
    intro t
    by_cases ct : t = w ∨ t = w'
    · have e1 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = -1 := ite_eq_left ct
      rw [e1]
      rcases ct with ct | ct
      · rw [ct]
        exact hw1
      · rw [ct]
        exact hw2
    · have e1 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = 1 := ite_eq_right ct
      rw [e1]
      exact hrest t (fun h1 => ct (Or.inl h1)) (fun h1 => ct (Or.inr h1))
  refine ⟨w, w', hww, fun u v => ?_⟩
  rw [← hk (u + v), hf' u, hg' v, hmul s1 u v]
  ring

/-- **Theorem 4.31, equality, `h` small and `f` a character (`q ≥ 8`).**  Then
`g` is `±` the same character and the word is the sum of two diagonals. -/
theorem thm431_small_char [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (hq : (8 : ℤ) ≤ (Fintype.card G : ℤ))
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4))
    (ε1 : ℤ) (s1 : S) (hε1 : ε1 = 1 ∨ ε1 = -1) (hf' : ∀ u, f u = ε1 * χ s1 u) :
    ∃ w w' : G, w ≠ w' ∧
      ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1 := by
  have term := small_equality_termwise χ hmul hcol f g h hf hg hh4 hT
  have e0 : ∑ u, χ s1 u * χ s1 u = (Fintype.card G : ℤ) :=
    (hrowo s1 s1).trans (by simp)
  have hF1 : ∑ u, f u * χ s1 u = ε1 * (Fintype.card G : ℤ) := by
    rw [← e0, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun u _ => by
      rw [hf' u]
      ring)
  have hne : ∑ u, f u * χ s1 u ≠ 0 := by
    rw [hF1]
    rcases hε1 with a | a <;> rw [a] <;> omega
  have pt := equality_point (∑ u, f u * χ s1 u) (∑ v, g v * χ s1 v)
    (∑ w, h w * χ s1 w) ((Fintype.card G : ℤ) - 4) (by omega)
    (abs_le.mp (hh4 s1)).1 (abs_le.mp (hh4 s1)).2 (term s1) hne
  have hG2 : (∑ v, g v * χ s1 v) ^ 2 = (Fintype.card G : ℤ) ^ 2 := by
    rw [pt.2, hF1]
    rcases hε1 with a | a <;> rw [a] <;> ring
  obtain ⟨ε2, hε2, hg'⟩ := pm_abs_character g (χ s1) hg (hχ s1)
    (abs_eq_of_sq_eq _ _ (by omega) hG2)
  exact two_diagonals_of_characters χ hχ hmul hcol hrowo hq f g h hh ε1 ε2 hε1 hε2
    s1 s1 hf' hg' hT

/-- **Theorem 4.31, equality for `q = 8`, `h` small and `f` a defect: impossible.**
Then `f̂(s) ≠ 0` for all `s`, so `ĥ(s)² = 16` for all `s` and `∑ ĥ² = 128 ≠ 64`. -/
theorem thm431_small_defect_eight [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S]
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (h8 : (Fintype.card G : ℤ) = 8)
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4))
    (ε1 : ℤ) (s1 : S) (x : G) (hε1 : ε1 = 1 ∨ ε1 = -1)
    (hf' : ∀ u, f u = ε1 * χ s1 u * (1 - 2 * (if u = x then 1 else 0))) :
    False := by
  have term := small_equality_termwise χ hmul hcol f g h hf hg hh4 hT
  have hS := table_card χ hcol hrowo
  rw [h8] at hS
  have hS8 : (Fintype.card S : ℤ) = 8 := by linarith
  have hall : ∀ s, (∑ w, h w * χ s w) ^ 2 = ((Fintype.card G : ℤ) - 4) ^ 2 := by
    intro s
    have hne : ∑ u, f u * χ s u ≠ 0 := by
      rw [defect_coef χ (Fintype.card G : ℤ) hrowo ε1 s1 s x
        (fun u => if u = x then 1 else 0) f (fun _ => rfl) hf']
      by_cases c : s1 = s
      · have e : (if s1 = s then (Fintype.card G : ℤ) else 0)
            = (Fintype.card G : ℤ) := by simp [c]
        rw [e]
        rcases hε1 with a | a <;> rcases hχ s1 x with b | b <;>
          rcases hχ s x with d | d <;> rw [a, b, d] <;> omega
      · have e : (if s1 = s then (Fintype.card G : ℤ) else 0) = 0 := by simp [c]
        rw [e]
        rcases hε1 with a | a <;> rcases hχ s1 x with b | b <;>
          rcases hχ s x with d | d <;> rw [a, b, d] <;> omega
    exact (equality_point (∑ u, f u * χ s u) (∑ v, g v * χ s v) (∑ w, h w * χ s w)
      ((Fintype.card G : ℤ) - 4) (by omega) (abs_le.mp (hh4 s)).1
      (abs_le.mp (hh4 s)).2 (term s) hne).1
  have hp := walsh_parseval_pm χ hcol h hh
  rw [Finset.sum_congr rfl (fun s _ => hall s)] at hp
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hp
  rw [hS8, h8] at hp
  norm_num at hp

/-- The three termwise equalities at one point, for `q = 8`: either
`x = y = z = 0`, or `x, y, z ∈ {4, -4}` with `xyz > 0`. -/
theorem three_small_point (x y z : ℤ) (hx1 : -4 ≤ x) (hx2 : x ≤ 4) (hy1 : -4 ≤ y)
    (hy2 : y ≤ 4) (hz1 : -4 ≤ z) (hz2 : z ≤ 4)
    (t1 : 2 * (x * y * z) = 4 * (x ^ 2 + y ^ 2))
    (t2 : 2 * (x * z * y) = 4 * (x ^ 2 + z ^ 2))
    (t3 : 2 * (y * z * x) = 4 * (y ^ 2 + z ^ 2)) :
    (x = 0 ∧ y = 0 ∧ z = 0) ∨ (x = 4 ∧ y = 4 ∧ z = 4) ∨ (x = 4 ∧ y = -4 ∧ z = -4) ∨
      (x = -4 ∧ y = 4 ∧ z = -4) ∨ (x = -4 ∧ y = -4 ∧ z = 4) := by
  have a1 : x * x = y * y := by nlinarith [t2, t3]
  have a2 : x * x = z * z := by nlinarith [t1, t3]
  have p : x * y * z = 4 * (x * x) := by nlinarith [t1, a1]
  clear t1 t2 t3
  interval_cases x <;> interval_cases y <;>
    first
      | omega
      | (interval_cases z <;> omega)

/-- If `a_s ∈ {0, 4, -4}`, `∑ a_s² = 64` and `∑ a_s = ±8`, then the number of
negative `a_s` is odd (`1` or `3`), so the product of the signs is `-1`. -/
theorem sign_prod_neg {S : Type*} [Fintype S] (a : S → ℤ)
    (ha : ∀ s, a s = 0 ∨ a s = 4 ∨ a s = -4) (h2 : ∑ s, a s ^ 2 = 64)
    (h1 : ∑ s, a s = 8 ∨ ∑ s, a s = -8) :
    ∏ s, (if a s < 0 then (-1 : ℤ) else 1) = -1 := by
  have e1 : ∀ s, (if a s < 0 then (-1 : ℤ) else 1)
      = (-1 : ℤ) ^ (if a s < 0 then 1 else 0 : ℕ) := by
    intro s
    by_cases c : a s < 0
    · simp [c]
    · simp [c]
  have e2 : ((∑ s, (if a s < 0 then 1 else 0 : ℕ) : ℕ) : ℤ) * 32
      = ∑ s, (a s ^ 2 - 4 * a s) := by
    rw [Nat.cast_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun s _ => ?_)
    rcases ha s with h | h | h <;> rw [h] <;> norm_num
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, h2] at e2
  rw [Finset.prod_congr rfl (fun s _ => e1 s), Finset.prod_pow_eq_pow_sum]
  rcases h1 with h1 | h1
  · rw [h1] at e2
    have hn : ∑ s, (if a s < 0 then 1 else 0 : ℕ) = 1 := by omega
    rw [hn]
    norm_num
  · rw [h1] at e2
    have hn : ∑ s, (if a s < 0 then 1 else 0 : ℕ) = 3 := by omega
    rw [hn]
    norm_num

/-- **Theorem 4.31, equality for `q = 8`, all of `f, g, h` small: impossible.** -/
theorem thm431_three_small_eight [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (h8 : (Fintype.card G : ℤ) = 8)
    (f g h : G → ℤ) (hf : ∀ u, f u = 1 ∨ f u = -1) (hg : ∀ v, g v = 1 ∨ g v = -1)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hf4 : ∀ s, |∑ u, f u * χ s u| ≤ (Fintype.card G : ℤ) - 4)
    (hg4 : ∀ s, |∑ v, g v * χ s v| ≤ (Fintype.card G : ℤ) - 4)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    False := by
  have c4 : (Fintype.card G : ℤ) - 4 = 4 := by omega
  have hT2 : ∑ u, ∑ v, f u * h v * g (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
    (T_swap23 hG f g h).symm.trans hT
  have hT3 : ∑ u, ∑ v, g u * h v * f (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
    ((T_swap12 f g h).trans (T_swap23 hG g f h)).symm.trans hT
  have t1 := small_equality_termwise χ hmul hcol f g h hf hg hh4 hT
  have t2 := small_equality_termwise χ hmul hcol f h g hf hh hg4 hT2
  have t3 := small_equality_termwise χ hmul hcol g h f hg hh hf4 hT3
  have D : ∀ s, ((∑ u, f u * χ s u) = 0 ∧ (∑ v, g v * χ s v) = 0 ∧ (∑ w, h w * χ s w) = 0) ∨
      ((∑ u, f u * χ s u) = 4 ∧ (∑ v, g v * χ s v) = 4 ∧ (∑ w, h w * χ s w) = 4) ∨
      ((∑ u, f u * χ s u) = 4 ∧ (∑ v, g v * χ s v) = -4 ∧ (∑ w, h w * χ s w) = -4) ∨
      ((∑ u, f u * χ s u) = -4 ∧ (∑ v, g v * χ s v) = 4 ∧ (∑ w, h w * χ s w) = -4) ∨
      ((∑ u, f u * χ s u) = -4 ∧ (∑ v, g v * χ s v) = -4 ∧ (∑ w, h w * χ s w) = 4) := by
    intro s
    have b1 := hf4 s
    have b2 := hg4 s
    have b3 := hh4 s
    rw [c4] at b1 b2 b3
    have u1 := t1 s
    have u2 := t2 s
    have u3 := t3 s
    rw [c4] at u1 u2 u3
    exact three_small_point (∑ u, f u * χ s u) (∑ v, g v * χ s v) (∑ w, h w * χ s w)
      (abs_le.mp b1).1 (abs_le.mp b1).2 (abs_le.mp b2).1 (abs_le.mp b2).2
      (abs_le.mp b3).1 (abs_le.mp b3).2 u1 u2 u3
  have sgn : ∀ k : G → ℤ, (∀ u, k u = 1 ∨ k u = -1) →
      (∀ s, ∑ u, k u * χ s u = 0 ∨ ∑ u, k u * χ s u = 4 ∨ ∑ u, k u * χ s u = -4) →
      ∏ s, (if ∑ u, k u * χ s u < 0 then (-1 : ℤ) else 1) = -1 := by
    intro k hk hk4
    have p2 := walsh_parseval_pm χ hcol k hk
    rw [h8] at p2
    have p1 := walsh_coef_sum χ hχ hmul hcol k
    rw [h8] at p1
    have q2 : ∑ s, (∑ u, k u * χ s u) ^ 2 = 64 := p2.trans (by norm_num)
    have q1 : ∑ s, ∑ u, k u * χ s u = 8 ∨ ∑ s, ∑ u, k u * χ s u = -8 := by
      rcases hk 0 with a | a <;> rw [a] at p1 <;> omega
    exact sign_prod_neg (fun s => ∑ u, k u * χ s u) hk4 q2 q1
  have PF := sgn f hf (fun s => by
    rcases D s with ⟨a, _, _⟩ | ⟨a, _, _⟩ | ⟨a, _, _⟩ |
      ⟨a, _, _⟩ | ⟨a, _, _⟩ <;> omega)
  have PG := sgn g hg (fun s => by
    rcases D s with ⟨_, a, _⟩ | ⟨_, a, _⟩ | ⟨_, a, _⟩ |
      ⟨_, a, _⟩ | ⟨_, a, _⟩ <;> omega)
  have PH := sgn h hh (fun s => by
    rcases D s with ⟨_, _, a⟩ | ⟨_, _, a⟩ | ⟨_, _, a⟩ |
      ⟨_, _, a⟩ | ⟨_, _, a⟩ <;> omega)
  have hone : ∏ s, ((if (∑ u, f u * χ s u) < 0 then (-1 : ℤ) else 1)
      * (if (∑ v, g v * χ s v) < 0 then (-1 : ℤ) else 1)
      * (if (∑ w, h w * χ s w) < 0 then (-1 : ℤ) else 1)) = 1 :=
    Finset.prod_eq_one (fun s _ => by
      rcases D s with ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ <;>
        rw [a, b, c] <;> norm_num)
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, PF, PG, PH] at hone
  norm_num at hone

/-- **Theorem 4.31, equality for `q = 8`, `h` small.**  If `|ĥ(s)| ≤ 4` for all
`s` and `T = 32`, the word is the sum of two diagonals. -/
theorem thm431_small_eight [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (h8 : (Fintype.card G : ℤ) = 8)
    (α β f g h : G → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1) (hβ : ∀ v, β v = 0 ∨ β v = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hh : ∀ w, h w = 1 ∨ h w = -1)
    (hh4 : ∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ w w' : G, w ≠ w' ∧
      ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1 := by
  have hf : ∀ u, f u = 1 ∨ f u = -1 := by
    intro u
    rw [hfα u]
    rcases hα u with a | a <;> rw [a] <;> norm_num
  have hg : ∀ v, g v = 1 ∨ g v = -1 := by
    intro v
    rw [hgβ v]
    rcases hβ v with a | a <;> rw [a] <;> norm_num
  have hT2 : ∑ u, ∑ v, g u * f v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
    (T_swap12 f g h).symm.trans hT
  have swap : (∃ w w' : G, w ≠ w' ∧
        ∀ u v, g u * f v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1) →
      ∃ w w' : G, w ≠ w' ∧
        ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1 := by
    rintro ⟨w, w', hww, hpt⟩
    refine ⟨w, w', hww, fun a b => ?_⟩
    have hp := hpt b a
    rw [add_comm b a] at hp
    rw [← hp]
    ring
  rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) α f hα hfα with
    hfs | ⟨⟨ε1, s1, hε1, hf'⟩, _⟩ | ⟨⟨ε1, s1, x, hε1, hf'⟩, _⟩
  · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, _⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, _⟩
    · exact (thm431_three_small_eight hG χ hχ hmul hcol h8 f g h hf hg hh
        hfs hgs hh4 hT).elim
    · exact swap (thm431_small_char χ hχ hmul hcol hrowo (by omega) g f h hg hf hh
        hh4 hT2 ε2 s2 hε2 hg')
    · exact (thm431_small_defect_eight χ hχ hmul hcol hrowo h8 g f h hg hf hh
        hh4 hT2 ε2 s2 y hε2 hg').elim
  · exact thm431_small_char χ hχ hmul hcol hrowo (by omega) f g h hf hg hh
      hh4 hT ε1 s1 hε1 hf'
  · exact (thm431_small_defect_eight χ hχ hmul hcol hrowo h8 f g h hf hg hh
      hh4 hT ε1 s1 x hε1 hf').elim

/-- **Theorem 4.31 (the words of minimum weight, `q = 8`).**  Same statement as
`thm431_classification`, for a group of order `8`: if `a ≡ b ≡ c (mod 2)` and
`T = q (q - 4) = 32`, the word is the sum of two diagonals, of two columns or
of two rows. -/
theorem thm431_classification_eight [Fintype G] [DecidableEq G] {S : Type*} [Fintype S]
    [DecidableEq S] (hG : ∀ x : G, x + x = 0)
    (χ : S → G → ℤ) (hχ : ∀ s u, χ s u = 1 ∨ χ s u = -1)
    (hmul : ∀ s u v, χ s (u + v) = χ s u * χ s v)
    (hcol : ∀ u v, ∑ s, χ s u * χ s v = if u = v then (Fintype.card G : ℤ) else 0)
    (hrowo : ∀ s s', ∑ u, χ s u * χ s' u
      = if s = s' then (Fintype.card G : ℤ) else 0)
    (s00 : S) (h1 : ∀ u, χ s00 u = 1) (k : ℤ) (hk : (Fintype.card G : ℤ) = 4 * k)
    (h8 : (Fintype.card G : ℤ) = 8)
    (α β γ f g h : G → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4)) :
    ∃ w w' : G, w ≠ w' ∧
      ((∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  have hf1 : ∀ u, f u = 1 ∨ f u = -1 := by
    intro u
    rw [hfα u]
    rcases hα u with a | a <;> rw [a] <;> norm_num
  have hg1 : ∀ v, g v = 1 ∨ g v = -1 := by
    intro v
    rw [hgβ v]
    rcases hβ v with a | a <;> rw [a] <;> norm_num
  have hh1 : ∀ w, h w = 1 ∨ h w = -1 := by
    intro w
    rw [hhγ w]
    rcases hγ w with a | a <;> rw [a] <;> norm_num
  -- the three ways in which one function is small
  have small_h : (∀ s, |∑ w, h w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hhs
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_small_eight hG χ hχ hmul hcol hrowo s00 h1 k hk h8 α β f g h
        hα hβ hfα hgβ hh1 hhs hT
    exact ⟨w, w', hww, Or.inl hpt⟩
  have small_g : (∀ s, |∑ w, g w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hgs
    have hT3 : ∑ u, ∑ v, f u * h v * g (u + v)
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
      (T_swap23 hG f g h).symm.trans hT
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_small_eight hG χ hχ hmul hcol hrowo s00 h1 k hk h8 α γ f h g
        hα hγ hfα hhγ hg1 hgs hT3
    refine ⟨w, w', hww, Or.inr (Or.inl (fun a b => ?_))⟩
    have hp := hpt a (a + b)
    have e : a + (a + b) = b := shear_label hG a b
    rw [e] at hp
    rw [← hp]
    ring
  have small_f : (∀ s, |∑ w, f w * χ s w| ≤ (Fintype.card G : ℤ) - 4) →
      ∃ w w' : G, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
    intro hfs
    have hT3 : ∑ u, ∑ v, g u * h v * f (u + v)
        = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) :=
      ((T_swap12 f g h).trans (T_swap23 hG g f h)).symm.trans hT
    obtain ⟨w, w', hww, hpt⟩ :=
      thm431_small_eight hG χ hχ hmul hcol hrowo s00 h1 k hk h8 β γ g h f
        hβ hγ hgβ hhγ hf1 hfs hT3
    refine ⟨w, w', hww, Or.inr (Or.inr (fun a b => ?_))⟩
    have hp := hpt b (a + b)
    have e : b + (a + b) = a := by
      rw [add_comm a b]
      exact shear_label hG b a
    rw [e] at hp
    rw [← hp]
    ring
  rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) α f hα hfα with
    hfs | ⟨⟨ε1, s1, hε1, hf'⟩, pa⟩ | ⟨⟨ε1, s1, x, hε1, hf'⟩, pa⟩
  · exact small_f hfs
  · -- `f` is a character
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · exact small_g hgs
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · exact small_h hhs
      · -- three characters: impossible, since `T ∈ {0, ±q²}`
        exfalso
        have e : ∑ u, ∑ v, f u * g v * h (u + v)
            = ∑ u, ∑ v, (ε1 * χ s1 u) * (ε2 * χ s2 v) * (ε3 * χ s3 (u + v)) :=
          Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
            rw [hf' u, hg' v, hh' (u + v)]))
        rw [e] at hT
        rcases three_characters_values χ hmul hrowo ε1 ε2 ε3 hε1 hε2 hε3 s1 s2 s3
          with v0 | v1 | v2
        · rw [v0, h8] at hT
          norm_num at hT
        · rw [v1, h8] at hT
          norm_num at hT
        · rw [v2, h8] at hT
          norm_num at hT
      · exfalso
        omega
    · exfalso
      omega
  · -- `f` is a defect
    rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) β g hβ hgβ with
      hgs | ⟨⟨ε2, s2, hε2, hg'⟩, pb⟩ | ⟨⟨ε2, s2, y, hε2, hg'⟩, pb⟩
    · exact small_g hgs
    · exfalso
      omega
    · rcases walsh_type χ hχ hrowo s00 h1 k hk (by omega) γ h hγ hhγ with
        hhs | ⟨⟨ε3, s3, hε3, hh'⟩, pc⟩ | ⟨⟨ε3, s3, w, hε3, hh'⟩, pc⟩
      · exact small_h hhs
      · exfalso
        omega
      · -- three defects: impossible, since `q² - T ≥ 2 (3q - 6) > 4q`
        exfalso
        by_cases c : s1 = s3 ∧ s2 = s3
        · obtain ⟨c1, c2⟩ := c
          rw [c1] at hf'
          rw [c2] at hg'
          have hsq : ∀ u, χ s3 u ^ 2 = 1 := by
            intro u
            rcases hχ s3 u with b | b <;> rw [b] <;> norm_num
          have h3 := thm431_three_defects (χ s3) (hmul s3) hsq (by omega) ε1 ε2 ε3
            hε1 hε2 hε3 x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          rw [hT, h8] at h3
          norm_num at h3
        · have h3 := thm431_three_defects_mixed χ hχ hmul hcol hrowo (by omega)
            ε1 ε2 ε3 hε1 hε2 hε3 s1 s2 s3 c x y w (fun u => if u = x then 1 else 0)
            (fun v => if v = y then 1 else 0) (fun t => if t = w then 1 else 0)
            f g h (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) hf' hg' hh'
          rw [hT, h8] at h3
          norm_num at h3

/-- **Theorem 4.31 for the I-Ching table (`m = 3`), with no hypothesis.**  A
word of weight `16` of `Hull(C_RCD(3))` (`T = 32`) is the sum of two parallel
dyadic diagonals, of two columns or of two rows.  This replaces the computer
check of Example 4.32. -/
theorem iching_hull_min_words
    (α β γ f g h : (Fin 3 → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v) = 32) :
    ∃ w w' : Fin 3 → ZMod 2, w ≠ w' ∧
      ((∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  have hcq : ((Fintype.card (Fin 3 → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ 3 := by
    rw [pi_card]
    norm_num
  have hc8 : ((Fintype.card (Fin 3 → ZMod 2) : ℕ) : ℤ) = 8 :=
    hcq.trans (by norm_num)
  obtain ⟨k, hk⟩ := pi_card_four 3 (by omega)
  exact thm431_classification_eight (pi_add_self 3) (piChar 3) (piChar_pm 3)
    (piChar_mul 3)
    (fun u v => by
      rw [hcq]
      exact piChar_col 3 u v)
    (fun s s' => by
      rw [hcq]
      exact piChar_row 3 s s')
    (0 : Fin 3 → ZMod 2) (piChar_zero 3) k hk hc8
    α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc
    (hT.trans (by
      rw [hc8]
      norm_num))

/-- **Theorem 4.31 (the words of minimum weight) for every `m ≥ 3`**, with no
hypothesis: a word of weight `2q` of `Hull(C_RCD(m))` is the sum of two parallel
dyadic diagonals, of two columns or of two rows. -/
theorem dyadic_hull_min_words_all (m : ℕ) (hm : 3 ≤ m)
    (α β γ f g h : (Fin m → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2)
    (hT : ∑ u, ∑ v, f u * g v * h (u + v) = (2 : ℤ) ^ m * ((2 : ℤ) ^ m - 4)) :
    ∃ w w' : Fin m → ZMod 2, w ≠ w' ∧
      ((∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  rcases Nat.lt_or_ge m 4 with h4 | h4
  · have hm3 : m = 3 := by omega
    subst hm3
    exact iching_hull_min_words α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc
      (hT.trans (by norm_num))
  · exact dyadic_hull_min_words m h4 α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc hT

/-! ## Theorem 4.31: the converse, and the characterisation of the words of weight `2q`

Conversely, if `(-1)^{F(u,v)} = -1` exactly on two parallel lines (two
diagonals `D_w, D_{w'}`, two columns or two rows, `w ≠ w'`), then
`T = q (q - 4)`, i.e. `wt(F) = 2q`.  Together with the classification this
gives: a word of `Hull(C_RCD(m))`, `m ≥ 3`, has weight `2q` if and only if it
is the sum of two parallel lines. -/

omit [AddCommGroup G] in
/-- `∑_t ε(t) = q - 4` if `ε = -1` at two distinct points and `1` elsewhere. -/
theorem sum_two_marked [Fintype G] [DecidableEq G] (w w' : G) (hww : w ≠ w') :
    ∑ t, (if t = w ∨ t = w' then (-1 : ℤ) else 1) = (Fintype.card G : ℤ) - 4 := by
  have e : ∀ t, (if t = w ∨ t = w' then (-1 : ℤ) else 1)
      = 1 - 2 * ((if t = w then 1 else 0) + (if t = w' then 1 else 0)) := by
    intro t
    by_cases c1 : t = w
    · have c2 : ¬ (t = w') := fun c2 => hww (c1.symm.trans c2)
      have e0 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = -1 := by simp [c1]
      have e1 : (if t = w then (1 : ℤ) else 0) = 1 := by simp [c1]
      have e2 : (if t = w' then (1 : ℤ) else 0) = 0 := by simp [c2]
      rw [e0, e1, e2]
      norm_num
    · have e1 : (if t = w then (1 : ℤ) else 0) = 0 := by simp [c1]
      by_cases c2 : t = w'
      · have e0 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = -1 := by simp [c2]
        have e2 : (if t = w' then (1 : ℤ) else 0) = 1 := by simp [c2]
        rw [e0, e1, e2]
        norm_num
      · have e0 : (if t = w ∨ t = w' then (-1 : ℤ) else 1) = 1 := by simp [c1, c2]
        have e2 : (if t = w' then (1 : ℤ) else 0) = 0 := by simp [c2]
        rw [e0, e1, e2]
        norm_num
  have s2 : ∑ t, ((if t = w then (1 : ℤ) else 0) + (if t = w' then 1 else 0)) = 2 := by
    rw [Finset.sum_add_distrib]
    simp
  rw [Finset.sum_congr rfl (fun t _ => e t), Finset.sum_sub_distrib,
    ← Finset.mul_sum, s2]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  norm_num

/-- The sum of two diagonals has `T = q (q - 4)`. -/
theorem two_diagonals_T [Fintype G] [DecidableEq G] (w w' : G) (hww : w ≠ w')
    (f g h : G → ℤ)
    (hpt : ∀ u v, f u * g v * h (u + v) = if u + v = w ∨ u + v = w' then -1 else 1) :
    ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
  have e : ∀ u, ∑ v, f u * g v * h (u + v) = (Fintype.card G : ℤ) - 4 := by
    intro u
    have e1 : ∑ v, (if u + v = w ∨ u + v = w' then (-1 : ℤ) else 1)
        = ∑ t, (if t = w ∨ t = w' then (-1 : ℤ) else 1) :=
      (dyadic_row_bijective u).sum_comp (fun t => if t = w ∨ t = w' then (-1 : ℤ) else 1)
    rw [Finset.sum_congr rfl (fun v _ => hpt u v), e1, sum_two_marked w w' hww]
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- The sum of two columns has `T = q (q - 4)`. -/
theorem two_columns_T [Fintype G] [DecidableEq G] (w w' : G) (hww : w ≠ w')
    (f g h : G → ℤ)
    (hpt : ∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) :
    ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
  have e : ∀ u, ∑ v, f u * g v * h (u + v) = (Fintype.card G : ℤ) - 4 := by
    intro u
    rw [Finset.sum_congr rfl (fun v _ => hpt u v), sum_two_marked w w' hww]
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- The sum of two rows has `T = q (q - 4)`. -/
theorem two_rows_T' [Fintype G] [DecidableEq G] (w w' : G) (hww : w ≠ w')
    (f g h : G → ℤ)
    (hpt : ∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1) :
    ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
  have e : ∀ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * (if u = w ∨ u = w' then (-1 : ℤ) else 1) := by
    intro u
    rw [Finset.sum_congr rfl (fun v _ => hpt u v)]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [Finset.sum_congr rfl (fun u _ => e u), ← Finset.mul_sum,
    sum_two_marked w w' hww]

/-- **Theorem 4.31 (converse).**  The sum of two parallel lines (two diagonals,
two columns or two rows) has `T = q (q - 4)`, i.e. weight `2q`. -/
theorem two_lines_T [Fintype G] [DecidableEq G] (w w' : G) (hww : w ≠ w')
    (f g h : G → ℤ)
    (hpt : (∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) :
    ∑ u, ∑ v, f u * g v * h (u + v)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 4) := by
  rcases hpt with hp | hp | hp
  · exact two_diagonals_T w w' hww f g h hp
  · exact two_columns_T w w' hww f g h hp
  · exact two_rows_T' w w' hww f g h hp

/-- **Theorem 4.31, second statement, as an equivalence (`m ≥ 3`, no
hypothesis).**  Let `α, β, γ` be the indicator functions of `A_1, B_1, C_1`
with `|A_1| ≡ |B_1| ≡ |C_1| (mod 2)`.  The word of `Hull(C_RCD(m))` has weight
`2q` (`T = q (q - 4)`) if and only if it is the sum of two parallel dyadic
diagonals, of two columns or of two rows. -/
theorem dyadic_hull_min_words_iff (m : ℕ) (hm : 3 ≤ m)
    (α β γ f g h : (Fin m → ZMod 2) → ℤ) (hα : ∀ u, α u = 0 ∨ α u = 1)
    (hβ : ∀ v, β v = 0 ∨ β v = 1) (hγ : ∀ w, γ w = 0 ∨ γ w = 1)
    (hfα : ∀ u, f u = 1 - 2 * α u) (hgβ : ∀ v, g v = 1 - 2 * β v)
    (hhγ : ∀ w, h w = 1 - 2 * γ w)
    (hab : (∑ u, α u) % 2 = (∑ v, β v) % 2)
    (hbc : (∑ v, β v) % 2 = (∑ w, γ w) % 2) :
    ∑ u, ∑ v, f u * g v * h (u + v) = (2 : ℤ) ^ m * ((2 : ℤ) ^ m - 4) ↔
      ∃ w w' : Fin m → ZMod 2, w ≠ w' ∧
        ((∀ u v, f u * g v * h (u + v)
            = if u + v = w ∨ u + v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
          (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  constructor
  · intro hT
    exact dyadic_hull_min_words_all m hm α β γ f g h hα hβ hγ hfα hgβ hhγ hab hbc hT
  · rintro ⟨w, w', hww, hpt⟩
    have key := two_lines_T w w' hww f g h hpt
    rw [hcq] at key
    exact key

/-! ## Theorem 4.31: the number `3 · C(q, 2)` of words of minimum weight

A sum of two parallel lines is given by a parallel class (rows, columns or
diagonals) and a set `s` of two labels: its sign function is `-1` exactly on
the cells whose coordinate in that class lies in `s`.  For `q ≥ 3` different
pairs (class, `s`) give different words, and there are `3 · C(q, 2)` of them. -/

/-- The three parallel classes of the net of the table `u + v`. -/
inductive LineClass
  | row
  | col
  | diag
  deriving DecidableEq

/-- `LineClass` has the three elements `row`, `col`, `diag`.  (Written by hand:
`deriving Fintype` produces an ill-typed term in this Mathlib version.) -/
instance : Fintype LineClass where
  elems := {LineClass.row, LineClass.col, LineClass.diag}
  complete := fun x => by cases x <;> simp

/-- The label of the line of the class `c` through the cell `p = (u, v)`. -/
def lineCoord (c : LineClass) (p : G × G) : G :=
  match c with
  | LineClass.row => p.1
  | LineClass.col => p.2
  | LineClass.diag => p.1 + p.2

/-- The sign function of the sum of the lines of the class `c` with labels in
`s`: `-1` on these lines and `1` elsewhere. -/
def twoLines [DecidableEq G] (c : LineClass) (s : Finset G) (p : G × G) : ℤ :=
  if lineCoord c p ∈ s then -1 else 1

/-- Two lines of different classes meet: the coordinates in two different
classes can be prescribed independently. -/
theorem lineCoord_pair (c d : LineClass) (hcd : c ≠ d) (a b : G) :
    ∃ p : G × G, lineCoord c p = a ∧ lineCoord d p = b := by
  cases c <;> cases d
  · exact absurd rfl hcd
  · exact ⟨(a, b), rfl, rfl⟩
  · refine ⟨(a, b - a), rfl, ?_⟩
    change a + (b - a) = b
    abel
  · exact ⟨(b, a), rfl, rfl⟩
  · exact absurd rfl hcd
  · refine ⟨(b - a, a), rfl, ?_⟩
    change b - a + a = b
    abel
  · refine ⟨(b, a - b), ?_, rfl⟩
    change b + (a - b) = a
    abel
  · refine ⟨(a - b, b), ?_, rfl⟩
    change a - b + b = a
    abel
  · exact absurd rfl hcd

/-- Every label occurs in every class. -/
theorem lineCoord_surjective (c : LineClass) (a : G) :
    ∃ p : G × G, lineCoord c p = a := by
  cases c
  · exact ⟨(a, 0), rfl⟩
  · exact ⟨(0, a), rfl⟩
  · refine ⟨(a, 0), ?_⟩
    change a + 0 = a
    exact add_zero a

/-- **Theorem 4.31 (the sums of two parallel lines are pairwise different).**
For `q ≥ 3`, the class and the two labels are determined by the word. -/
theorem twoLines_injective [Fintype G] [DecidableEq G] (hq : 3 ≤ Fintype.card G)
    (c d : LineClass) (s t : Finset G) (hs : s.card = 2) (ht : t.card = 2)
    (h : twoLines c s = twoLines d t) : c = d ∧ s = t := by
  have key : ∀ p : G × G, lineCoord c p ∈ s ↔ lineCoord d p ∈ t := by
    intro p
    have hp := congrFun h p
    unfold twoLines at hp
    by_cases c1 : lineCoord c p ∈ s
    · by_cases c2 : lineCoord d p ∈ t
      · exact ⟨fun _ => c2, fun _ => c1⟩
      · exfalso
        have e1 : (if lineCoord c p ∈ s then (-1 : ℤ) else 1) = -1 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (-1 : ℤ) else 1) = 1 := by simp [c2]
        rw [e1, e2] at hp
        norm_num at hp
    · by_cases c2 : lineCoord d p ∈ t
      · exfalso
        have e1 : (if lineCoord c p ∈ s then (-1 : ℤ) else 1) = 1 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (-1 : ℤ) else 1) = -1 := by simp [c2]
        rw [e1, e2] at hp
        norm_num at hp
      · exact ⟨fun h1 => absurd h1 c1, fun h2 => absurd h2 c2⟩
  have hcd : c = d := by
    by_contra hne
    obtain ⟨a, ha⟩ : ∃ a, a ∈ s := Finset.card_pos.mp (by omega)
    have hb : ∃ b, b ∉ t := by
      by_contra hall
      have hall' : ∀ b, b ∈ t := fun b => by
        by_contra hb
        exact hall ⟨b, hb⟩
      have ht' : t = Finset.univ := Finset.eq_univ_iff_forall.mpr hall'
      rw [ht', Finset.card_univ] at ht
      omega
    obtain ⟨b, hb⟩ := hb
    obtain ⟨p, hp1, hp2⟩ := lineCoord_pair c d hne a b
    have k := key p
    rw [hp1, hp2] at k
    exact hb (k.mp ha)
  refine ⟨hcd, Finset.ext (fun a => ?_)⟩
  obtain ⟨p, hp⟩ := lineCoord_surjective c a
  have k := key p
  rw [← hcd, hp] at k
  exact k

/-- The map (class, pair of labels) `↦` word is injective for `q ≥ 3`. -/
theorem twoLines_index_injective [Fintype G] [DecidableEq G]
    (hq : 3 ≤ Fintype.card G) :
    Function.Injective
      (fun x : LineClass × {s : Finset G // s.card = 2} => twoLines x.1 x.2.1) := by
  rintro ⟨c, s, hs⟩ ⟨d, t, ht⟩ h
  obtain ⟨h1, h2⟩ := twoLines_injective hq c d s t hs ht h
  subst h1
  subst h2
  rfl

omit [AddCommGroup G] in
/-- There are `3 · C(q, 2)` pairs (class, pair of labels).  (If `rfl` fails for
`h3`, use `by decide`.) -/
theorem twoLines_index_card [Fintype G] :
    Fintype.card (LineClass × {s : Finset G // s.card = 2})
      = 3 * (Fintype.card G).choose 2 := by
  have h3 : Fintype.card LineClass = 3 := rfl
  rw [Fintype.card_prod, Fintype.card_finset_len, h3]

/-- The words of `dyadic_hull_min_words_iff` are the words `twoLines c s` with
`|s| = 2`. -/
theorem min_word_as_twoLines [DecidableEq G] (w w' : G) (hww : w ≠ w')
    (f g h : G → ℤ)
    (hpt : (∀ u v, f u * g v * h (u + v)
          = if u + v = w ∨ u + v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if v = w ∨ v = w' then -1 else 1) ∨
        (∀ u v, f u * g v * h (u + v) = if u = w ∨ u = w' then -1 else 1)) :
    ∃ c : LineClass, ∃ s : Finset G, s.card = 2 ∧
      ∀ u v, f u * g v * h (u + v) = twoLines c s (u, v) := by
  rcases hpt with hp | hp | hp
  · refine ⟨LineClass.diag, {w, w'}, Finset.card_pair hww, fun u v => ?_⟩
    rw [hp u v]
    simp [twoLines, lineCoord]
  · refine ⟨LineClass.col, {w, w'}, Finset.card_pair hww, fun u v => ?_⟩
    rw [hp u v]
    simp [twoLines, lineCoord]
  · refine ⟨LineClass.row, {w, w'}, Finset.card_pair hww, fun u v => ?_⟩
    rw [hp u v]
    simp [twoLines, lineCoord]

/-! ## Theorems 3.11 and 4.27: `dim Hull = rank - 2` for even `q`

Let `L` be a Latin square of even order `q`, in characteristic `2`.  A word of
`C_L^⊥` is `F(u,v) = A(u) + B(v) + C(L(u,v))`; put `a = ∑ A`, `b = ∑ B`,
`c = ∑ C`.  We show:

* the pair `(a + b, b + c)` depends only on the word `F`, not on the triple
  `(A, B, C)` (`hull_parity_well_defined`);
* `F` lies in the hull if and only if `(a + b, b + c) = (0, 0)`
  (`hull_iff_parity_zero`);
* every pair `(e1, e2)` occurs (`hull_parity_surjective`).

So `F ↦ (a + b, b + c)` is a linear map from `C_L^⊥` onto `K²` with kernel
`Hull(C_L)`; over `F_2` this gives `dim Hull(C_L) = rank_2 N_3(L) - 2`, the
first equality of Theorem 4.27 (and the second half of Theorem 3.11).  The
same argument for words `A(u) + B(v)` and the map `F ↦ (a, b)` gives
`dim Hull(C_RC) = (2q - 1) - 2 = 2q - 3` (first half of Theorem 3.11). -/

omit [AddCommGroup G] in
/-- **Theorem 4.27 (the parities are invariants of the word).**  If two triples
give the same word of `C_L^⊥` and `q` is even, then `a + b = a' + b'` and
`b + c = b' + c'`. -/
theorem hull_parity_well_defined [Fintype G] (h2 : (2 : K) = 0)
    (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C A' B' C' : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G)
    (hw : ∀ u v, A u + B v + C (L u v) = A' u + B' v + C' (L u v)) :
    ∑ u, A u + ∑ v, B v = ∑ u, A' u + ∑ v, B' v ∧
      ∑ v, B v + ∑ t, C t = ∑ v, B' v + ∑ t, C' t := by
  classical
  have hr : ∀ u, ∑ v, ((A u - A' u) + (B v - B' v) + (C (L u v) - C' (L u v))) = 0 :=
    fun u => Finset.sum_eq_zero (fun v _ => by linear_combination hw u v)
  have hc : ∀ v, ∑ u, ((A u - A' u) + (B v - B' v) + (C (L u v) - C' (L u v))) = 0 :=
    fun v => Finset.sum_eq_zero (fun u _ => by linear_combination hw u v)
  have hs : ∀ t, ∑ u, ∑ v, ((A u - A' u) * (if L u v = t then 1 else 0)
      + (B v - B' v) * (if L u v = t then 1 else 0)
      + (C (L u v) - C' (L u v)) * (if L u v = t then 1 else 0)) = 0 :=
    fun t => Finset.sum_eq_zero (fun u _ => Finset.sum_eq_zero (fun v _ => by
      linear_combination (if L u v = t then (1 : K) else 0) * hw u v))
  have key : (∑ u, (A u - A' u) = ∑ v, (B v - B' v)) ∧
      (∑ v, (B v - B' v) = ∑ t, (C t - C' t)) :=
    (lemma429 h2 L hrow hcol (fun u => A u - A' u) (fun v => B v - B' v)
      (fun t => C t - C' t) k hk u0).mp ⟨hr, hc, hs⟩
  obtain ⟨k1, k2⟩ := key
  simp only [Finset.sum_sub_distrib] at k1 k2
  constructor
  · linear_combination k1 + (∑ v, B v - ∑ v, B' v) * h2
  · linear_combination k2 + (∑ t, C t - ∑ t, C' t) * h2

omit [AddCommGroup G] in
/-- **Theorem 4.27 (the hull is the kernel of the parity map).**  For even `q`
in characteristic `2`, the word `F` is orthogonal to all rows, columns and
symbol classes if and only if `a + b = 0` and `b + c = 0`. -/
theorem hull_iff_parity_zero [Fintype G] [DecidableEq G] (h2 : (2 : K) = 0)
    (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (A B C : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    ((∀ u, ∑ v, (A u + B v + C (L u v)) = 0) ∧
      (∀ v, ∑ u, (A u + B v + C (L u v)) = 0) ∧
      (∀ t, ∑ u, ∑ v, (A u * (if L u v = t then 1 else 0)
          + B v * (if L u v = t then 1 else 0)
          + C (L u v) * (if L u v = t then 1 else 0)) = 0))
      ↔ (∑ u, A u + ∑ v, B v = 0 ∧ ∑ v, B v + ∑ t, C t = 0) := by
  refine (lemma429 h2 L hrow hcol A B C k hk u0).trans ⟨?_, ?_⟩
  · rintro ⟨e1, e2⟩
    exact ⟨by linear_combination e1 + (∑ v, B v) * h2,
      by linear_combination e2 + (∑ t, C t) * h2⟩
  · rintro ⟨e1, e2⟩
    exact ⟨by linear_combination e1 - (∑ v, B v) * h2,
      by linear_combination e2 - (∑ t, C t) * h2⟩

omit [AddCommGroup G] in
/-- **Theorem 4.27 (the parity map is onto).**  Every pair `(e1, e2)` is the
pair `(a + b, b + c)` of some word: take `e1` times a row plus `e2` times a
symbol class. -/
theorem hull_parity_surjective [Fintype G] (u0 : G) (e1 e2 : K) :
    ∃ A B C : G → K, ∑ u, A u + ∑ v, B v = e1 ∧ ∑ v, B v + ∑ t, C t = e2 := by
  classical
  refine ⟨fun u => if u = u0 then e1 else 0, fun _ => 0,
    fun t => if t = u0 then e2 else 0, ?_, ?_⟩
  · simp
  · simp

omit [AddCommGroup G] in
/-- **Theorem 3.11 for `C_RC` (hull criterion).**  For even `q` in
characteristic `2`, the word `A(u) + B(v)` is orthogonal to all rows and
columns if and only if `a = 0` and `b = 0`. -/
theorem rc_hull_criterion [Fintype G] (h2 : (2 : K) = 0) (A B : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    ((∀ u, ∑ v, (A u + B v) = 0) ∧ (∀ v, ∑ u, (A u + B v) = 0))
      ↔ (∑ u, A u = 0 ∧ ∑ v, B v = 0) := by
  have er : ∀ u, ∑ v, (A u + B v) = ∑ v, B v := by
    intro u
    rw [Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [hk]
    push_cast
    linear_combination (k : K) * A u * h2
  have ec : ∀ v, ∑ u, (A u + B v) = ∑ u, A u := by
    intro v
    rw [Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [hk]
    push_cast
    linear_combination (k : K) * B v * h2
  constructor
  · rintro ⟨hr, hc⟩
    have r := hr u0
    rw [er u0] at r
    have c := hc u0
    rw [ec u0] at c
    exact ⟨c, r⟩
  · rintro ⟨ha, hb⟩
    refine ⟨fun u => ?_, fun v => ?_⟩
    · rw [er u]
      exact hb
    · rw [ec v]
      exact ha

omit [AddCommGroup G] in
/-- **Theorem 3.11 for `C_RC` (the parities are invariants of the word).**  If
`A(u) + B(v) = A'(u) + B'(v)` for all `u, v` and `q` is even, then `a = a'` and
`b = b'`. -/
theorem rc_parity_well_defined [Fintype G] (h2 : (2 : K) = 0) (A B A' B' : G → K)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G)
    (hw : ∀ u v, A u + B v = A' u + B' v) :
    ∑ u, A u = ∑ u, A' u ∧ ∑ v, B v = ∑ v, B' v := by
  have ea : ∀ u, A u - A' u = B' u0 - B u0 := fun u => by
    linear_combination hw u u0
  have eb : ∀ v, B v - B' v = A' u0 - A u0 := fun v => by
    linear_combination hw u0 v
  have sa : ∑ u, (A u - A' u) = 0 := by
    rw [Finset.sum_congr rfl (fun u _ => ea u)]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [hk]
    push_cast
    linear_combination (k : K) * (B' u0 - B u0) * h2
  have sb : ∑ v, (B v - B' v) = 0 := by
    rw [Finset.sum_congr rfl (fun v _ => eb v)]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [hk]
    push_cast
    linear_combination (k : K) * (A' u0 - A u0) * h2
  rw [Finset.sum_sub_distrib] at sa sb
  exact ⟨by linear_combination sa, by linear_combination sb⟩

omit [AddCommGroup G] in
/-- **Theorem 3.11 for `C_RC` (the parity map is onto).** -/
theorem rc_parity_surjective [Fintype G] (u0 : G) (e1 e2 : K) :
    ∃ A B : G → K, ∑ u, A u = e1 ∧ ∑ v, B v = e2 := by
  classical
  refine ⟨fun u => if u = u0 then e1 else 0, fun v => if v = u0 then e2 else 0, ?_, ?_⟩
  · simp
  · simp

/-! ## Theorem 4.27 as an equality of dimensions

The statements of the previous section are now turned into the equality
`dim C_L^⊥ = dim Hull(C_L) + 2` of dimensions over a field `F` of
characteristic `2`, for any Latin square of even order.

* `finrank_range_of_onto`: if `Φ : V → W` and `π : V → U` are linear, `π` is onto
  and `ker Φ ≤ ker π`, then `dim Φ(V) = dim Φ(ker π) + dim U` (three applications
  of the rank-nullity theorem).
* `wordMap F L : (A, B, C) ↦ F`, `F(u,v) = A(u) + B(v) + C(L(u,v))`; its range
  is `C_L^⊥`, the code spanned by the lines of the net.
* `parityMap F : (A, B, C) ↦ (a + b, b + c)`; by `hull_iff_parity_zero` the image
  of its kernel under `wordMap` is `Hull(C_L)`.

(The names `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.range_comp`,
`LinearMap.ker_comp`, `Submodule.range_subtype`,
`Submodule.comapSubtypeEquivOfLe`, `LinearEquiv.finrank_eq`,
`Module.finrank_prod`, `Module.finrank_self` are those of recent Mathlib.) -/

/-- Rank-nullity, three times: if `π` is onto and `ker Φ ≤ ker π`, then
`dim range Φ = dim Φ(ker π) + dim U`. -/
theorem finrank_range_of_onto {F V W U : Type*} [Field F] [AddCommGroup V]
    [Module F V] [AddCommGroup W] [Module F W] [AddCommGroup U] [Module F U]
    [FiniteDimensional F V] (Φ : V →ₗ[F] W) (π : V →ₗ[F] U)
    (hsurj : Function.Surjective π)
    (hker : LinearMap.ker Φ ≤ LinearMap.ker π) :
    Module.finrank F (LinearMap.range Φ)
      = Module.finrank F ((LinearMap.ker π).map Φ) + Module.finrank F U := by
  have h1 := LinearMap.finrank_range_add_finrank_ker Φ
  have h2 := LinearMap.finrank_range_add_finrank_ker π
  have h3 := LinearMap.finrank_range_add_finrank_ker
    (Φ.comp (LinearMap.ker π).subtype)
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at h2
  rw [LinearMap.range_comp, Submodule.range_subtype, LinearMap.ker_comp] at h3
  have h4 : Module.finrank F ((LinearMap.ker Φ).comap (LinearMap.ker π).subtype)
      = Module.finrank F (LinearMap.ker Φ) :=
    (Submodule.comapSubtypeEquivOfLe hker).finrank_eq
  omega

omit [AddCommGroup G] in
/-- The word map `(A, B, C) ↦ F`, `F(u,v) = A(u) + B(v) + C(L(u,v))`.  Its range
is `C_L^⊥`, the span of the lines of the net of `L`. -/
def wordMap (F : Type*) [Field F] (L : G → G → G) :
    ((G → F) × (G → F) × (G → F)) →ₗ[F] (G × G → F) where
  toFun x := fun p => x.1 p.1 + x.2.1 p.2 + x.2.2 (L p.1 p.2)
  map_add' x y := by
    funext p
    simp
    ring
  map_smul' c x := by
    funext p
    simp
    ring

omit [AddCommGroup G] in
/-- The parity map `(A, B, C) ↦ (a + b, b + c)`. -/
def parityMap (F : Type*) [Field F] [Fintype G] :
    ((G → F) × (G → F) × (G → F)) →ₗ[F] (F × F) where
  toFun x := (∑ u, x.1 u + ∑ v, x.2.1 v, ∑ v, x.2.1 v + ∑ t, x.2.2 t)
  map_add' x y := by
    refine Prod.ext ?_ ?_
    · simp [Finset.sum_add_distrib]
      ring
    · simp [Finset.sum_add_distrib]
      ring
  map_smul' c x := by
    refine Prod.ext ?_ ?_
    · simp [← Finset.mul_sum]
      ring
    · simp [← Finset.mul_sum]
      ring

omit [AddCommGroup G] in
/-- **Theorem 4.27 (`dim Hull(C_L) = rank_2 N_3(L) - 2`).**  Let `L` be a Latin
square of even order `q` and `F` a field of characteristic `2`.  Then
`dim C_L^⊥ = dim Hull(C_L) + 2`, where `C_L^⊥ = range (wordMap F L)` and
`Hull(C_L)` is the image under `wordMap` of the kernel of the parity map
(`hull_iff_parity_zero`). -/
theorem hull_finrank [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    Module.finrank F (LinearMap.range (wordMap F L))
      = Module.finrank F
          ((LinearMap.ker (parityMap (G := G) F)).map (wordMap F L)) + 2 := by
  have hker : LinearMap.ker (wordMap F L) ≤ LinearMap.ker (parityMap (G := G) F) := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    have hw0 : ∀ u v, x.1 u + x.2.1 v + x.2.2 (L u v) = 0 :=
      fun u v => congrFun hx (u, v)
    have hw : ∀ u v, x.1 u + x.2.1 v + x.2.2 (L u v) = (0 : F) + 0 + 0 :=
      fun u v => (hw0 u v).trans (by norm_num)
    obtain ⟨p1, p2⟩ := hull_parity_well_defined h2 L hrow hcol x.1 x.2.1 x.2.2
      (fun _ => 0) (fun _ => 0) (fun _ => 0) k hk u0 hw
    have q1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := p1.trans (by simp)
    have q2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := p2.trans (by simp)
    exact Prod.ext q1 q2
  have hsurj : Function.Surjective (parityMap (G := G) F) := by
    rintro ⟨e1, e2⟩
    obtain ⟨A, B, C, r1, r2⟩ := hull_parity_surjective u0 e1 e2
    exact ⟨(A, B, C), Prod.ext r1 r2⟩
  have e : Module.finrank F (F × F) = 2 := by simp
  rw [finrank_range_of_onto (wordMap F L) (parityMap (G := G) F) hsurj hker, e]

/-! ## Theorem 3.11 for `C_RC`: `dim C_RC^⊥ = 2q - 1` and `dim Hull(C_RC) = 2q - 3`

The words of `C_RC^⊥` are `F(u,v) = A(u) + B(v)`.  The kernel of
`(A, B) ↦ F` consists of the pairs `(c, -c)` of constant functions, so it has
dimension `1` and `dim C_RC^⊥ = 2q - 1`.  For even `q` in characteristic `2`
the map `F ↦ (a, b)` is well defined, onto `F²`, with kernel the hull
(`rc_hull_criterion`), so `dim Hull(C_RC) = 2q - 3`.  Dimensions are natural
numbers, so the statements are written without subtraction. -/

omit [AddCommGroup G] in
/-- The word map `(A, B) ↦ F`, `F(u,v) = A(u) + B(v)`; its range is `C_RC^⊥`. -/
def rcWordMap (F : Type*) [Field F] :
    ((G → F) × (G → F)) →ₗ[F] (G × G → F) where
  toFun x := fun p => x.1 p.1 + x.2 p.2
  map_add' x y := by
    funext p
    simp
    ring
  map_smul' c x := by
    funext p
    simp
    ring

omit [AddCommGroup G] in
/-- The parity map `(A, B) ↦ (a, b)`. -/
def rcParityMap (F : Type*) [Field F] [Fintype G] :
    ((G → F) × (G → F)) →ₗ[F] (F × F) where
  toFun x := (∑ u, x.1 u, ∑ v, x.2 v)
  map_add' x y := by
    refine Prod.ext ?_ ?_
    · simp [Finset.sum_add_distrib]
    · simp [Finset.sum_add_distrib]
  map_smul' c x := by
    refine Prod.ext ?_ ?_
    · simp [← Finset.mul_sum]
    · simp [← Finset.mul_sum]

omit [AddCommGroup G] in
/-- The kernel of `(A, B) ↦ A(u) + B(v)` is spanned by `(1, -1)`: it has
dimension `1`. -/
theorem rc_ker_finrank {F : Type*} [Field F] (u0 : G) :
    Module.finrank F (LinearMap.ker (rcWordMap (G := G) F)) = 1 := by
  have hv : ((fun _ => 1, fun _ => -1) : (G → F) × (G → F))
      ∈ LinearMap.ker (rcWordMap (G := G) F) := by
    rw [LinearMap.mem_ker]
    funext p
    change (1 : F) + (-1) = 0
    norm_num
  refine finrank_eq_one ⟨_, hv⟩ ?_ ?_
  · intro h0
    have e : (1 : F) = 0 := congrFun (congrArg Prod.fst (congrArg Subtype.val h0)) u0
    exact one_ne_zero e
  · rintro ⟨w, hw⟩
    rw [LinearMap.mem_ker] at hw
    have hw0 : ∀ u v, w.1 u + w.2 v = 0 := fun u v => congrFun hw (u, v)
    refine ⟨w.1 u0, Subtype.ext (Prod.ext (funext fun u => ?_) (funext fun v => ?_))⟩
    · change w.1 u0 * 1 = w.1 u
      linear_combination hw0 u0 u0 - hw0 u u0
    · change w.1 u0 * (-1) = w.2 v
      linear_combination (-1 : F) * hw0 u0 v

omit [AddCommGroup G] in
/-- **`dim C_RC^⊥ = 2q - 1`**, written as `dim C_RC^⊥ + 1 = 2q`. -/
theorem rc_range_finrank [Fintype G] {F : Type*} [Field F] (u0 : G) :
    Module.finrank F (LinearMap.range (rcWordMap (G := G) F)) + 1
      = 2 * Fintype.card G := by
  have h := LinearMap.finrank_range_add_finrank_ker (rcWordMap (G := G) F)
  have e : Module.finrank F ((G → F) × (G → F))
      = Fintype.card G + Fintype.card G := by simp
  rw [rc_ker_finrank u0, e] at h
  omega

omit [AddCommGroup G] in
/-- **Theorem 3.11 for `C_RC`, relative form.**  For even `q` in characteristic
`2`, `dim C_RC^⊥ = dim Hull(C_RC) + 2`, the hull being the image of the kernel
of the parity map (`rc_hull_criterion`). -/
theorem rc_hull_finrank [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    Module.finrank F (LinearMap.range (rcWordMap (G := G) F))
      = Module.finrank F
          ((LinearMap.ker (rcParityMap (G := G) F)).map (rcWordMap (G := G) F)) + 2 := by
  have hker : LinearMap.ker (rcWordMap (G := G) F)
      ≤ LinearMap.ker (rcParityMap (G := G) F) := by
    intro x hx
    rw [LinearMap.mem_ker] at hx ⊢
    have hw0 : ∀ u v, x.1 u + x.2 v = 0 := fun u v => congrFun hx (u, v)
    have hw : ∀ u v, x.1 u + x.2 v = (0 : F) + 0 :=
      fun u v => (hw0 u v).trans (by norm_num)
    obtain ⟨p1, p2⟩ := rc_parity_well_defined h2 x.1 x.2 (fun _ => 0) (fun _ => 0)
      k hk u0 hw
    have q1 : ∑ u, x.1 u = 0 := p1.trans (by simp)
    have q2 : ∑ v, x.2 v = 0 := p2.trans (by simp)
    exact Prod.ext q1 q2
  have hsurj : Function.Surjective (rcParityMap (G := G) F) := by
    rintro ⟨e1, e2⟩
    obtain ⟨A, B, r1, r2⟩ := rc_parity_surjective u0 e1 e2
    exact ⟨(A, B), Prod.ext r1 r2⟩
  have e : Module.finrank F (F × F) = 2 := by simp
  rw [finrank_range_of_onto (rcWordMap (G := G) F) (rcParityMap (G := G) F) hsurj hker, e]

omit [AddCommGroup G] in
/-- **Theorem 3.11: `dim Hull(C_RC) = 2q - 3`** for even `q` in characteristic
`2`, written as `dim Hull(C_RC) + 3 = 2q`. -/
theorem rc_hull_dim [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    Module.finrank F
        ((LinearMap.ker (rcParityMap (G := G) F)).map (rcWordMap (G := G) F)) + 3
      = 2 * Fintype.card G := by
  have a := rc_range_finrank (F := F) u0
  have b := rc_hull_finrank h2 k hk u0
  omega

/-! ## Theorems 3.6 and 3.11 for `C_RCD(m)`: the dimensions `3q - m - 2` and `3q - m - 4`

Here `G = F_2^m`, `q = 2^m`, `L(u,v) = u + v` and the field is `F_2`.  By
Lemma 3.4 the kernel of the word map `(A, B, C) ↦ A(u) + B(v) + C(u+v)` is the
image of the injective linear map

  `(D, α, β) ↦ (D + α, D + β, D + α + β)`,  `D` a linear form on `F_2^m`,

so it has dimension `m + 2`.  Hence `dim C_RCD(m)^⊥ = 3q - m - 2`
(Theorem 3.6; equivalently `dim C_RCD(m) = q² - 3q + m + 2`) and, for
`m ≥ 1`, `dim Hull(C_RCD(m)) = 3q - m - 4` (Theorem 3.11).  The statements are
written without subtraction, with `q = Fintype.card (Fin m → ZMod 2)`
(`pi_card : q = 2 ^ m`). -/

/-- The dependencies of Lemma 3.4: `(D, α, β) ↦ (D + α, D + β, D + α + β)`. -/
def depMap (m : ℕ) :
    (Module.Dual (ZMod 2) (Fin m → ZMod 2) × ZMod 2 × ZMod 2) →ₗ[ZMod 2]
      (((Fin m → ZMod 2) → ZMod 2) × ((Fin m → ZMod 2) → ZMod 2)
        × ((Fin m → ZMod 2) → ZMod 2)) where
  toFun x := (fun u => x.1 u + x.2.1, fun v => x.1 v + x.2.2,
    fun w => x.1 w + x.2.1 + x.2.2)
  map_add' x y := by
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · simp
      ring
    · simp
      ring
    · simp
      ring
  map_smul' c x := by
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · simp
      ring
    · simp
      ring
    · simp
      ring

/-- `depMap` is injective: `α = A(0)`, `β = B(0)`, `D = A + α`. -/
theorem depMap_injective (m : ℕ) : Function.Injective (depMap m) := by
  intro x y hxy
  have h1 : ∀ u, x.1 u + x.2.1 = y.1 u + y.2.1 :=
    fun u => congrFun (congrArg Prod.fst hxy) u
  have h2 : ∀ v, x.1 v + x.2.2 = y.1 v + y.2.2 :=
    fun v => congrFun (congrArg (fun z => z.2.1) hxy) v
  have a : x.2.1 = y.2.1 := by
    have e := h1 0
    rw [map_zero, map_zero, zero_add, zero_add] at e
    exact e
  have b : x.2.2 = y.2.2 := by
    have e := h2 0
    rw [map_zero, map_zero, zero_add, zero_add] at e
    exact e
  have d : x.1 = y.1 := LinearMap.ext (fun u => by linear_combination h1 u - a)
  exact Prod.ext d (Prod.ext a b)

/-- **Lemma 3.4 as an equality of subspaces**: the dependencies among the row,
column and dyadic checks are exactly the triples `(D + α, D + β, D + α + β)`. -/
theorem depMap_range (m : ℕ) :
    LinearMap.range (depMap m)
      = LinearMap.ker (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    rw [LinearMap.mem_ker]
    funext p
    change (x.1 p.1 + x.2.1) + (x.1 p.2 + x.2.2)
      + (x.1 (p.1 + p.2) + x.2.1 + x.2.2) = 0
    rw [map_add]
    linear_combination (x.1 p.1 + x.1 p.2 + x.2.1 + x.2.2) * two_eq_zero_zmod2
  · intro x hx
    rw [LinearMap.mem_ker] at hx
    have h : ∀ u v, x.1 u + x.2.1 v + x.2.2 (u + v) = 0 :=
      fun u v => congrFun hx (u, v)
    obtain ⟨hadd, hA, hB, h0⟩ := dep_forward two_eq_zero_zmod2 x.1 x.2.1 x.2.2 h
    have hD : ∀ a b : Fin m → ZMod 2,
        x.2.2 (a + b) + x.2.2 0 = (x.2.2 a + x.2.2 0) + (x.2.2 b + x.2.2 0) :=
      fun a b => by linear_combination hadd a b
    refine ⟨((AddMonoidHom.mk' (fun w => x.2.2 w + x.2.2 0) hD).toZModLinearMap 2,
      x.1 0, x.2.1 0), ?_⟩
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · change (x.2.2 u + x.2.2 0) + x.1 0 = x.1 u
      exact (hA u).symm
    · change (x.2.2 v + x.2.2 0) + x.2.1 0 = x.2.1 v
      exact (hB v).symm
    · change (x.2.2 w + x.2.2 0) + x.1 0 + x.2.1 0 = x.2.2 w
      linear_combination (-1 : ZMod 2) * h0 + (x.2.2 0) * two_eq_zero_zmod2

/-- The dependency space has dimension `m + 2` (Lemma 3.4). -/
theorem rcd_ker_finrank (m : ℕ) :
    Module.finrank (ZMod 2)
        (LinearMap.ker (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))
      = m + 2 := by
  have e : Module.finrank (ZMod 2)
      (Module.Dual (ZMod 2) (Fin m → ZMod 2) × ZMod 2 × ZMod 2) = m + 2 := by
    rw [Module.finrank_prod, Module.finrank_prod, Subspace.dual_finrank_eq]
    simp
  rw [← depMap_range m, LinearMap.finrank_range_of_inj (depMap_injective m), e]

/-- **Theorem 3.6: `dim C_RCD(m)^⊥ = 3q - m - 2`**, written as
`dim C_RCD(m)^⊥ + (m + 2) = 3q`. -/
theorem rcd_range_finrank (m : ℕ) :
    Module.finrank (ZMod 2)
        (LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) + (m + 2)
      = 3 * Fintype.card (Fin m → ZMod 2) := by
  have h := LinearMap.finrank_range_add_finrank_ker
    (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))
  have e : Module.finrank (ZMod 2)
      (((Fin m → ZMod 2) → ZMod 2) × ((Fin m → ZMod 2) → ZMod 2)
        × ((Fin m → ZMod 2) → ZMod 2))
      = Fintype.card (Fin m → ZMod 2) + (Fintype.card (Fin m → ZMod 2)
        + Fintype.card (Fin m → ZMod 2)) := by
    rw [Module.finrank_prod, Module.finrank_prod, Module.finrank_fintype_fun_eq_card]
  rw [rcd_ker_finrank m, e] at h
  omega

/-- **Theorem 3.11: `dim Hull(C_RCD(m)) = 3q - m - 4`** for `m ≥ 1`, written as
`dim Hull(C_RCD(m)) + (m + 4) = 3q`.  The hull is the image under the word map
of the kernel of the parity map (`hull_iff_parity_zero`). -/
theorem rcd_hull_dim (m : ℕ) (hm : 1 ≤ m) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) + (m + 4)
      = 3 * Fintype.card (Fin m → ZMod 2) := by
  have hk : Fintype.card (Fin m → ZMod 2) = 2 * 2 ^ (m - 1) := by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
    rw [pi_card, Nat.add_sub_cancel_left, pow_add, pow_one]
  have a := rcd_range_finrank m
  have b := hull_finrank (F := ZMod 2) two_eq_zero_zmod2
    (fun u v : Fin m → ZMod 2 => u + v) (fun u => dyadic_row_bijective u)
    (fun v => dyadic_col_bijective v) (2 ^ (m - 1)) hk (0 : Fin m → ZMod 2)
  omega

/-! ## Theorem 4.34, Step 1: `Hull_2 = ⟨H_2, 1_{R_u} + 1_{C_v} + 1_{T_t}⟩`

`H_2(N_3(L))` is spanned by the sums `1_ℓ + 1_{ℓ'}` of two parallel lines.  A
coefficient function `A` on one parallel class with `∑ A = 0` is a combination
of the functions `δ_x + δ_{x0}` (`even_as_pairs`), so `H_2` is the image under
the word map of the triples `(A, B, C)` with `a = b = c = 0`, i.e. of the
kernel of `sumMap : (A, B, C) ↦ (a, b, c)`.  In characteristic `2`:

* `ker parityMap = ker sumMap ⊔ ⟨w_0⟩` with `w_0 = (δ_{u0}, δ_{v0}, δ_{t0})`
  (`ker_parity_eq_sup`), hence `Hull_2 = H_2 ⊔ ⟨1_{R_u} + 1_{C_v} + 1_{T_t}⟩`
  (`hull_eq_H2_sup`) and `H_2 ⊆ Hull_2` (`H2_le_hull`, Theorem 4.33 (i));
* `dim Hull_2 ≤ dim H_2 + 1` (`hull_finrank_le`);
* the adjoined vector lies in `H_2` if and only if some dependency
  `α(u) + β(v) + γ(L(u,v)) = 0` has `a = b = c = 1` (`w0_mem_H2_iff`); this is
  the criterion analysed in Step 2. -/

omit [AddCommGroup G] in
/-- A function with `∑ A = 0` is a combination of the functions `δ_x + δ_{x0}`:
`A = ∑_x A(x) (δ_x + δ_{x0})`. -/
theorem even_as_pairs [Fintype G] [DecidableEq G] (A : G → K) (x0 : G)
    (hA : ∑ x, A x = 0) (u : G) :
    A u = ∑ x, A x * ((if u = x then 1 else 0) + (if u = x0 then 1 else 0)) := by
  have e1 : ∑ x, A x * (if u = x then (1 : K) else 0) = A u := by simp
  have e2 : ∑ x, A x * (if u = x0 then (1 : K) else 0) = 0 := by
    rw [← Finset.sum_mul, hA, zero_mul]
  rw [Finset.sum_congr rfl (fun x _ => mul_add (A x) (if u = x then (1 : K) else 0)
    (if u = x0 then (1 : K) else 0)), Finset.sum_add_distrib, e1, e2, add_zero]

omit [AddCommGroup G] in
/-- The map `(A, B, C) ↦ (a, b, c)`. -/
def sumMap (F : Type*) [Field F] [Fintype G] :
    ((G → F) × (G → F) × (G → F)) →ₗ[F] (F × F × F) where
  toFun x := (∑ u, x.1 u, ∑ v, x.2.1 v, ∑ t, x.2.2 t)
  map_add' x y := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [Finset.sum_add_distrib]
    · simp [Finset.sum_add_distrib]
    · simp [Finset.sum_add_distrib]
  map_smul' c x := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [← Finset.mul_sum]
    · simp [← Finset.mul_sum]
    · simp [← Finset.mul_sum]

omit [AddCommGroup G] in
/-- The triple `(δ_{u0}, δ_{v0}, δ_{t0})`, whose word is
`1_{R_{u0}} + 1_{C_{v0}} + 1_{T_{t0}}`. -/
def w0Triple (F : Type*) [Field F] [DecidableEq G] (u0 v0 t0 : G) :
    ((G → F) × (G → F) × (G → F)) :=
  (fun u => if u = u0 then 1 else 0, fun v => if v = v0 then 1 else 0,
    fun t => if t = t0 then 1 else 0)

omit [AddCommGroup G] in
/-- In characteristic `2`, `a + b = b + c = 0` iff `(a, b, c)` is a multiple of
`(1, 1, 1)`: `ker parityMap = ker sumMap ⊔ ⟨w_0⟩`. -/
theorem ker_parity_eq_sup [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (h2 : (2 : F) = 0) (u0 v0 t0 : G) :
    LinearMap.ker (parityMap (G := G) F)
      = LinearMap.ker (sumMap (G := G) F) ⊔ Submodule.span F {w0Triple F u0 v0 t0} := by
  have e0 : (sumMap (G := G) F) (w0Triple F u0 v0 t0) = (1, 1, 1) := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [sumMap, w0Triple]
    · simp [sumMap, w0Triple]
    · simp [sumMap, w0Triple]
  apply le_antisymm
  · intro x hx
    rw [LinearMap.mem_ker] at hx
    have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx
    have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx
    refine Submodule.mem_sup.mpr ⟨x - (∑ u, x.1 u) • w0Triple F u0 v0 t0, ?_,
      (∑ u, x.1 u) • w0Triple F u0 v0 t0,
      Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _),
      sub_add_cancel _ _⟩
    rw [LinearMap.mem_ker, map_sub, map_smul, e0]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · change ∑ u, x.1 u - (∑ u, x.1 u) * 1 = 0
      ring
    · change ∑ v, x.2.1 v - (∑ u, x.1 u) * 1 = 0
      linear_combination p1 - (∑ u, x.1 u) * h2
    · change ∑ t, x.2.2 t - (∑ u, x.1 u) * 1 = 0
      linear_combination p2 - p1
  · refine sup_le ?_ ?_
    · intro x hx
      rw [LinearMap.mem_ker] at hx ⊢
      have s1 : ∑ u, x.1 u = 0 := congrArg Prod.fst hx
      have s2 : ∑ v, x.2.1 v = 0 := congrArg (fun z => z.2.1) hx
      have s3 : ∑ t, x.2.2 t = 0 := congrArg (fun z => z.2.2) hx
      refine Prod.ext ?_ ?_
      · change ∑ u, x.1 u + ∑ v, x.2.1 v = 0
        rw [s1, s2, add_zero]
      · change ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0
        rw [s2, s3, add_zero]
    · rw [Submodule.span_singleton_le_iff_mem, LinearMap.mem_ker]
      refine Prod.ext ?_ ?_
      · simp [parityMap, w0Triple, one_add_one_eq_two, h2]
      · simp [parityMap, w0Triple, one_add_one_eq_two, h2]

omit [AddCommGroup G] in
/-- **Theorem 4.34, Step 1.**  `Hull_2 = H_2 ⊔ ⟨1_{R_u} + 1_{C_v} + 1_{T_t}⟩`, for
every choice of `u, v, t`. -/
theorem hull_eq_H2_sup [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (h2 : (2 : F) = 0) (L : G → G → G) (u0 v0 t0 : G) :
    (LinearMap.ker (parityMap (G := G) F)).map (wordMap F L)
      = (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)
        ⊔ Submodule.span F {wordMap F L (w0Triple F u0 v0 t0)} := by
  rw [ker_parity_eq_sup h2 u0 v0 t0, Submodule.map_sup, Submodule.map_span,
    Set.image_singleton]

omit [AddCommGroup G] in
/-- **Theorem 4.33 (i): `H_2 ⊆ Hull_2`.** -/
theorem H2_le_hull [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (L : G → G → G) (u0 : G) :
    (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)
      ≤ (LinearMap.ker (parityMap (G := G) F)).map (wordMap F L) := by
  classical
  rw [hull_eq_H2_sup h2 L u0 u0 u0]
  exact le_sup_left

omit [AddCommGroup G] in
/-- **Theorem 4.34: `dim Hull_2 - dim H_2 ≤ 1`.** -/
theorem hull_finrank_le [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (L : G → G → G) (u0 : G) :
    Module.finrank F ((LinearMap.ker (parityMap (G := G) F)).map (wordMap F L))
      ≤ Module.finrank F ((LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)) + 1 := by
  classical
  rw [hull_eq_H2_sup h2 L u0 u0 u0]
  have h1 : Module.finrank F
      (Submodule.span F {wordMap F L (w0Triple F u0 u0 u0)}) ≤ 1 := by
    have h := finrank_span_le_card (R := F)
      ({wordMap F L (w0Triple F u0 u0 u0)} : Set (G × G → F))
    simpa using h
  exact (Submodule.finrank_add_le_finrank_add_finrank _ _).trans
    (Nat.add_le_add_left h1 _)

omit [AddCommGroup G] in
/-- **Theorem 4.34, Step 2 (the criterion).**  The adjoined word
`1_{R_u} + 1_{C_v} + 1_{T_t}` lies in `H_2` if and only if some dependency
`α(u) + β(v) + γ(L(u,v)) = 0` among the lines has `a = b = c = 1`. -/
theorem w0_mem_H2_iff [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (u0 v0 t0 : G) :
    wordMap F L (w0Triple F u0 v0 t0) ∈ (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)
      ↔ ∃ y : ((G → F) × (G → F) × (G → F)), wordMap F L y = 0 ∧
          ∑ u, y.1 u = 1 ∧ ∑ v, y.2.1 v = 1 ∧ ∑ t, y.2.2 t = 1 := by
  rw [Submodule.mem_map]
  constructor
  · rintro ⟨z, hz, hΦ⟩
    rw [LinearMap.mem_ker] at hz
    have s1 : ∑ u, z.1 u = 0 := congrArg Prod.fst hz
    have s2 : ∑ v, z.2.1 v = 0 := congrArg (fun w => w.2.1) hz
    have s3 : ∑ t, z.2.2 t = 0 := congrArg (fun w => w.2.2) hz
    refine ⟨w0Triple F u0 v0 t0 - z, by rw [map_sub, hΦ, sub_self], ?_, ?_, ?_⟩
    · change ∑ u, ((if u = u0 then (1 : F) else 0) - z.1 u) = 1
      rw [Finset.sum_sub_distrib, s1]
      simp
    · change ∑ v, ((if v = v0 then (1 : F) else 0) - z.2.1 v) = 1
      rw [Finset.sum_sub_distrib, s2]
      simp
    · change ∑ t, ((if t = t0 then (1 : F) else 0) - z.2.2 t) = 1
      rw [Finset.sum_sub_distrib, s3]
      simp
  · rintro ⟨y, hy, a, b, c⟩
    refine ⟨w0Triple F u0 v0 t0 - y, ?_, by rw [map_sub, hy, sub_zero]⟩
    rw [LinearMap.mem_ker]
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · change ∑ u, ((if u = u0 then (1 : F) else 0) - y.1 u) = 0
      rw [Finset.sum_sub_distrib, a]
      simp
    · change ∑ v, ((if v = v0 then (1 : F) else 0) - y.2.1 v) = 0
      rw [Finset.sum_sub_distrib, b]
      simp
    · change ∑ t, ((if t = t0 then (1 : F) else 0) - y.2.2 t) = 0
      rw [Finset.sum_sub_distrib, c]
      simp

/-! ## Theorem 4.34: `dim Hull_2 - dim H_2`, and the case `q ≡ 0 (mod 4)`

By Step 1, `dim Hull_2 = dim H_2 + 1` unless the adjoined word lies in `H_2`,
in which case `Hull_2 = H_2`.  By `w0_mem_H2_iff` the exceptional case means
that some dependency `α(u) + β(v) + γ(L(u,v)) = 0` has `a, b, c` all odd.

Such a dependency forces `q ≡ 2 (mod 4)`: with the signs `(-1)^α` etc. the
dependency reads `(-1)^{γ(L(u,v))} = (-1)^{α(u)} (-1)^{β(v)}`, and summing over
all cells gives `q (q - 2c) = (q - 2a)(q - 2b)`.  If `a, b, c` are odd and
`4 ∣ q`, the left side is divisible by `8` and the right side is `≡ 4 (mod 8)`.

Hence for every Latin square of order `q ≡ 0 (mod 4)`,
`dim Hull_2(N_3(L)) = dim H_2(N_3(L)) + 1`, with no hypothesis on `h(L)`
(the "otherwise" case of Theorem 4.34 for `4 ∣ q`; this counting argument
replaces the normalisation used in the paper for this case). -/

/-- `dim (s ⊔ ⟨v⟩) = dim s + 1` if `v ∉ s`. -/
theorem finrank_sup_span_singleton {F W : Type*} [Field F] [AddCommGroup W]
    [Module F W] [FiniteDimensional F W] (s : Submodule F W) (v : W) (hv : v ∉ s) :
    Module.finrank F ↥(s ⊔ Submodule.span F {v}) = Module.finrank F s + 1 := by
  have hv0 : v ≠ 0 := by
    intro h0
    apply hv
    rw [h0]
    exact s.zero_mem
  have hinf : s ⊓ Submodule.span F {v} = ⊥ := by
    rw [Submodule.eq_bot_iff]
    intro x hx
    obtain ⟨hxs, hxv⟩ := Submodule.mem_inf.mp hx
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hxv
    by_cases hc : c = 0
    · rw [hc, zero_smul]
    · exfalso
      apply hv
      have hm := Submodule.smul_mem s c⁻¹ hxs
      rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at hm
  have h := Submodule.finrank_sup_add_finrank_inf_eq s (Submodule.span F {v})
  rw [hinf, finrank_bot, finrank_span_singleton hv0] at h
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34.**  If the adjoined word is not in `H_2`, then
`dim Hull_2 = dim H_2 + 1`. -/
theorem hull_finrank_of_not_mem [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (h2 : (2 : F) = 0) (L : G → G → G) (u0 v0 t0 : G)
    (hn : wordMap F L (w0Triple F u0 v0 t0)
      ∉ (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)) :
    Module.finrank F ((LinearMap.ker (parityMap (G := G) F)).map (wordMap F L))
      = Module.finrank F ((LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)) + 1 := by
  rw [hull_eq_H2_sup h2 L u0 v0 t0]
  exact finrank_sup_span_singleton _ _ hn

omit [AddCommGroup G] in
/-- **Theorem 4.34.**  If the adjoined word is in `H_2`, then `Hull_2 = H_2`. -/
theorem hull_eq_H2_of_mem [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (h2 : (2 : F) = 0) (L : G → G → G) (u0 v0 t0 : G)
    (hm : wordMap F L (w0Triple F u0 v0 t0)
      ∈ (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)) :
    (LinearMap.ker (parityMap (G := G) F)).map (wordMap F L)
      = (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L) := by
  rw [hull_eq_H2_sup h2 L u0 v0 t0]
  exact sup_eq_left.mpr ((Submodule.span_singleton_le_iff_mem _ _).mpr hm)

/-- The sign `(-1)^x` of `x ∈ F_2`. -/
def sgn2 (x : ZMod 2) : ℤ := if x = 0 then 1 else -1

/-- `(-1)^c = (-1)^a (-1)^b` if `a + b + c = 0` in `F_2`. -/
theorem sgn2_dep : ∀ a b c : ZMod 2, a + b + c = 0 → sgn2 c = sgn2 a * sgn2 b := by
  decide

/-- `(-1)^x = 1 - 2 [x ≠ 0]`. -/
theorem sgn2_eq : ∀ x : ZMod 2, sgn2 x = 1 - 2 * (if x = 0 then 0 else 1) := by
  decide

/-- The integer `[x ≠ 0]` reduces to `x` modulo `2`. -/
theorem bit_cast (x : ZMod 2) : (((if x = 0 then 0 else 1 : ℤ)) : ZMod 2) = x := by
  rcases zmod2_cases x with h | h
  · rw [h]
    simp
  · rw [h]
    simp

omit [AddCommGroup G] in
/-- If `∑ α = 1` in `F_2` (i.e. `a = |α⁻¹(1)|` is odd), then
`∑ (-1)^α = q - 2a` with `a = 2n + 1`.  (If the name
`ZMod.intCast_zmod_eq_zero_iff_dvd` is not found, use
`(CharP.intCast_eq_zero_iff (ZMod 2) 2 _).mp e3`.) -/
theorem sgn2_sum_odd [Fintype G] (α : G → ZMod 2) (hα : ∑ u, α u = 1) :
    ∃ n : ℤ, ∑ u, sgn2 (α u) = (Fintype.card G : ℤ) - 2 * (2 * n + 1) := by
  have e1 : ∑ u, sgn2 (α u)
      = (Fintype.card G : ℤ) - 2 * ∑ u, (if α u = 0 then (0 : ℤ) else 1) := by
    rw [Finset.sum_congr rfl (fun u _ => sgn2_eq (α u)), Finset.sum_sub_distrib,
      ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have e2 : ((∑ u, (if α u = 0 then (0 : ℤ) else 1) : ℤ) : ZMod 2) = 1 := by
    rw [Int.cast_sum, Finset.sum_congr rfl (fun u _ => bit_cast (α u)), hα]
  have e3 : ((∑ u, (if α u = 0 then (0 : ℤ) else 1) - 1 : ℤ) : ZMod 2) = 0 := by
    rw [Int.cast_sub, e2, Int.cast_one, sub_self]
  have e4 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp e3
  obtain ⟨n, hn⟩ := e4
  push_cast at hn
  exact ⟨n, by
    rw [e1]
    linarith⟩

/-- The arithmetic: `q (q - 2c) = (q - 2a)(q - 2b)` is impossible for `q = 4k`
and `a, b, c` odd. -/
theorem no_odd_dep_int (k n1 n2 l : ℤ)
    (h : (4 * k) * (2 * l) = (4 * k - 2 * (2 * n1 + 1)) * (4 * k - 2 * (2 * n2 + 1))) :
    False := by
  have e : 8 * (k * l - 2 * (k - n1 - 1) * (k - n2 - 1) - (k - n1 - 1) - (k - n2 - 1))
      = 4 := by
    linear_combination h
  generalize k * l - 2 * (k - n1 - 1) * (k - n2 - 1) - (k - n1 - 1) - (k - n2 - 1) = X
    at e
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34, Step 2, for `4 ∣ q`.**  For a Latin square of order
`q ≡ 0 (mod 4)` no dependency among the lines has `a, b, c` all odd. -/
theorem no_odd_dependency [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k) (α β γ : G → ZMod 2)
    (hdep : ∀ u v, α u + β v + γ (L u v) = 0)
    (ha : ∑ u, α u = 1) (hb : ∑ v, β v = 1) (hc : ∑ t, γ t = 1) : False := by
  obtain ⟨n1, h1⟩ := sgn2_sum_odd α ha
  obtain ⟨n2, h2⟩ := sgn2_sum_odd β hb
  obtain ⟨n3, h3⟩ := sgn2_sum_odd γ hc
  have hprod : (Fintype.card G : ℤ) * ∑ t, sgn2 (γ t)
      = (∑ u, sgn2 (α u)) * (∑ v, sgn2 (β v)) := by
    have e : ∀ u, ∑ v, sgn2 (γ (L u v)) = ∑ t, sgn2 (γ t) :=
      fun u => (hrow u).sum_comp (fun t => sgn2 (γ t))
    have e2 : ∑ u, ∑ v, sgn2 (γ (L u v))
        = (Fintype.card G : ℤ) * ∑ t, sgn2 (γ t) := by
      rw [Finset.sum_congr rfl (fun u _ => e u)]
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    rw [← e2, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      sgn2_dep (α u) (β v) (γ (L u v)) (hdep u v)))
  rw [h1, h2, h3, hk] at hprod
  exact no_odd_dep_int k n1 n2 (2 * k - 2 * n3 - 1) (by linear_combination hprod)

omit [AddCommGroup G] in
/-- **Theorem 4.34 for `q ≡ 0 (mod 4)`.**  For every Latin square `L` of order
divisible by `4`, `dim Hull_2(N_3(L)) = dim H_2(N_3(L)) + 1` over `F_2`. -/
theorem hull_finrank_H2_mod_four [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k) (u0 : G) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 1 := by
  classical
  refine hull_finrank_of_not_mem two_eq_zero_zmod2 L u0 u0 u0 ?_
  intro hmem
  obtain ⟨y, hy, a, b, c⟩ := (w0_mem_H2_iff L u0 u0 u0).mp hmem
  exact no_odd_dependency L hrow k hk y.1 y.2.1 y.2.2
    (fun u v => congrFun hy (u, v)) a b c

/-! ## Theorem 4.34 for `q ≡ 2 (mod 4)`

Let `α(u) + β(v) + γ(L(u,v)) = 0` be a dependency in which `α` is not constant
(such dependencies exist exactly when `h(L) ≥ 1`: after normalisation they are
the nonzero loop homomorphisms).  Summing the signs along a row `u` gives
`∑ (-1)^γ = (-1)^{α(u)} ∑ (-1)^β`; taking two rows with different `α(u)` we get
`∑ (-1)^γ = ∑ (-1)^β = 0`, and a column then gives `∑ (-1)^α = 0`.  Hence
`a = b = c = q/2` (`nonconstant_dep_sums`), with no normalisation of `L`.

So for `q ≡ 2 (mod 4)` the adjoined word lies in `H_2` if and only if a
dependency with `α` non-constant exists (`w0_mem_H2_iff_nonconstant`):

* if it exists (`h(L) ≥ 1`), then `Hull_2 = H_2` (`hull_eq_H2_mod_four_two`);
* if not (`h(L) = 0`), then `dim Hull_2 = dim H_2 + 1`
  (`hull_finrank_H2_mod_four_two`).

Together with `hull_finrank_H2_mod_four` this is the second displayed formula
of Theorem 4.34. -/

/-- `(-1)^x = ±1`. -/
theorem sgn2_pm : ∀ x : ZMod 2, sgn2 x = 1 ∨ sgn2 x = -1 := by decide

/-- `(-1)^x = -(-1)^y` if `x ≠ y` in `F_2`. -/
theorem sgn2_ne : ∀ x y : ZMod 2, x ≠ y → sgn2 x = -sgn2 y := by decide

omit [AddCommGroup G] in
/-- **Theorem 4.34, Step 2 (`a = b = c = q/2`).**  In a dependency with `α`
non-constant, the three sign sums vanish. -/
theorem nonconstant_dep_sums [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (α β γ : G → ZMod 2)
    (hdep : ∀ u v, α u + β v + γ (L u v) = 0) (u1 u2 : G) (hne : α u1 ≠ α u2) :
    ∑ u, sgn2 (α u) = 0 ∧ ∑ v, sgn2 (β v) = 0 ∧ ∑ t, sgn2 (γ t) = 0 := by
  have hr : ∀ u, ∑ t, sgn2 (γ t) = sgn2 (α u) * ∑ v, sgn2 (β v) := by
    intro u
    have e : ∑ v, sgn2 (γ (L u v)) = ∑ t, sgn2 (γ t) :=
      (hrow u).sum_comp (fun t => sgn2 (γ t))
    rw [← e, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun v _ =>
      sgn2_dep (α u) (β v) (γ (L u v)) (hdep u v))
  have hc : ∀ v, ∑ t, sgn2 (γ t) = sgn2 (β v) * ∑ u, sgn2 (α u) := by
    intro v
    have e : ∑ u, sgn2 (γ (L u v)) = ∑ t, sgn2 (γ t) :=
      (hcol v).sum_comp (fun t => sgn2 (γ t))
    rw [← e, Finset.mul_sum]
    exact Finset.sum_congr rfl (fun u _ => by
      rw [sgn2_dep (α u) (β v) (γ (L u v)) (hdep u v)]
      ring)
  have r1 := hr u1
  have r2 := hr u2
  rw [sgn2_ne (α u1) (α u2) hne] at r1
  have hγ : ∑ t, sgn2 (γ t) = 0 := by linarith
  have hβ : ∑ v, sgn2 (β v) = 0 := by
    rw [hγ] at r2
    rcases sgn2_pm (α u2) with s | s <;> rw [s] at r2 <;> linarith
  have c1 := hc u1
  rw [hγ] at c1
  have hα : ∑ u, sgn2 (α u) = 0 := by
    rcases sgn2_pm (β u1) with s | s <;> rw [s] at c1 <;> linarith
  exact ⟨hα, hβ, hγ⟩

omit [AddCommGroup G] in
/-- If `∑ (-1)^α = 0` and `q = 4k + 2`, then `a = q/2 = 2k + 1` is odd:
`∑ α = 1` in `F_2`. -/
theorem sum_one_of_sgn2_zero [Fintype G] (α : G → ZMod 2) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2) (h0 : ∑ u, sgn2 (α u) = 0) :
    ∑ u, α u = 1 := by
  have e1 : ∑ u, sgn2 (α u)
      = (Fintype.card G : ℤ) - 2 * ∑ u, (if α u = 0 then (0 : ℤ) else 1) := by
    rw [Finset.sum_congr rfl (fun u _ => sgn2_eq (α u)), Finset.sum_sub_distrib,
      ← Finset.mul_sum]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  have hS : ∑ u, (if α u = 0 then (0 : ℤ) else 1) = 2 * k + 1 := by linarith
  have e2 : ((∑ u, (if α u = 0 then (0 : ℤ) else 1) : ℤ) : ZMod 2) = ∑ u, α u := by
    rw [Int.cast_sum]
    exact Finset.sum_congr rfl (fun u _ => bit_cast (α u))
  rw [← e2, hS]
  push_cast
  linear_combination (k : ZMod 2) * two_eq_zero_zmod2

omit [AddCommGroup G] in
/-- **Theorem 4.34, Step 2, for `q ≡ 2 (mod 4)`.**  The adjoined word
`1_{R_u} + 1_{C_v} + 1_{T_t}` lies in `H_2` if and only if there is a dependency
among the lines whose row part is not constant. -/
theorem w0_mem_H2_iff_nonconstant [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2) (u0 v0 t0 : G) :
    wordMap (ZMod 2) L (w0Triple (ZMod 2) u0 v0 t0)
        ∈ ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      ↔ ∃ y : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)),
          wordMap (ZMod 2) L y = 0 ∧ ∃ u1 u2, y.1 u1 ≠ y.1 u2 := by
  rw [w0_mem_H2_iff L u0 v0 t0]
  constructor
  · rintro ⟨y, hy, a, -, -⟩
    refine ⟨y, hy, ?_⟩
    by_contra hcon
    have hconst : ∀ u, y.1 u = y.1 u0 := fun u => by
      by_contra hne
      exact hcon ⟨u, u0, hne⟩
    have hc0 : ((Fintype.card G : ℕ) : ZMod 2) = 0 := by
      have e : (((Fintype.card G : ℕ) : ℤ) : ZMod 2) = ((4 * k + 2 : ℤ) : ZMod 2) :=
        congrArg Int.cast hk
      rw [Int.cast_natCast] at e
      rw [e]
      push_cast
      linear_combination (2 * (k : ZMod 2) + 1) * two_eq_zero_zmod2
    have hz : ∑ u, y.1 u = 0 := by
      rw [Finset.sum_congr rfl (fun u _ => hconst u)]
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      rw [hc0, zero_mul]
    rw [hz] at a
    exact zero_ne_one a
  · rintro ⟨y, hy, u1, u2, hne⟩
    obtain ⟨sa, sb, sc⟩ := nonconstant_dep_sums L hrow hcol y.1 y.2.1 y.2.2
      (fun u v => congrFun hy (u, v)) u1 u2 hne
    exact ⟨y, hy, sum_one_of_sgn2_zero y.1 k hk sa,
      sum_one_of_sgn2_zero y.2.1 k hk sb, sum_one_of_sgn2_zero y.2.2 k hk sc⟩

omit [AddCommGroup G] in
/-- **Theorem 4.34, the exceptional case.**  If `q ≡ 2 (mod 4)` and a dependency
with non-constant row part exists (`h(L) ≥ 1`), then `Hull_2 = H_2`. -/
theorem hull_eq_H2_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2)
    (y : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
    (hy : wordMap (ZMod 2) L y = 0) (u1 u2 : G) (hne : y.1 u1 ≠ y.1 u2) :
    ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      = ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) := by
  classical
  exact hull_eq_H2_of_mem two_eq_zero_zmod2 L u1 u1 u1
    ((w0_mem_H2_iff_nonconstant L hrow hcol k hk u1 u1 u1).mpr ⟨y, hy, u1, u2, hne⟩)

omit [AddCommGroup G] in
/-- **Theorem 4.34, `q ≡ 2 (mod 4)` and `h(L) = 0`.**  If every dependency has
constant row part, then `dim Hull_2 = dim H_2 + 1`. -/
theorem hull_finrank_H2_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2) (u0 : G)
    (hno : ∀ y : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)),
      wordMap (ZMod 2) L y = 0 → ∀ u1 u2, y.1 u1 = y.1 u2) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 1 := by
  classical
  refine hull_finrank_of_not_mem two_eq_zero_zmod2 L u0 u0 u0 ?_
  intro hmem
  obtain ⟨y, hy, u1, u2, hne⟩ :=
    (w0_mem_H2_iff_nonconstant L hrow hcol k hk u0 u0 u0).mp hmem
  exact hne (hno y hy u1 u2)

/-! ## Theorem 4.34 in terms of `h(L)`

Let `L` be normalised: `L u e = u` and `L e v = v` for some `e` (a loop).  The
loop homomorphisms are the maps `φ : G → F_2` with `φ(L(u,v)) = φ(u) + φ(v)`;
they form a space of dimension `h(L)`, so `h(L) ≥ 1` means that a nonzero one
exists.  We show that a dependency among the lines with non-constant row part
exists if and only if a nonzero loop homomorphism exists
(`nonconstant_dep_iff_hom`).  With the previous sections this gives the second
formula of Theorem 4.34 for a loop of order `q ≡ 2 (mod 4)`:

* `h(L) ≥ 1`  ⟹  `Hull_2 = H_2`               (`thm434_hom`);
* `h(L) = 0`  ⟹  `dim Hull_2 = dim H_2 + 1`   (`thm434_no_hom`);

and `dim Hull_2 = dim H_2 + 1` whenever `4 ∣ q` (`hull_finrank_H2_mod_four`). -/

omit [AddCommGroup G] in
/-- A dependency with non-constant row part exists iff a nonzero loop
homomorphism `G → F_2` exists. -/
theorem nonconstant_dep_iff_hom (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) :
    (∃ y : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)),
        wordMap (ZMod 2) L y = 0 ∧ ∃ u1 u2, y.1 u1 ≠ y.1 u2)
      ↔ ∃ φ : G → ZMod 2, (∀ u v, φ (L u v) = φ u + φ v) ∧ ∃ u, φ u ≠ 0 := by
  constructor
  · rintro ⟨y, hy, u1, u2, hne⟩
    have h : ∀ u v, y.1 u + y.2.1 v + y.2.2 (L u v) = 0 :=
      fun u v => congrFun hy (u, v)
    have hγ : ∀ u, y.2.2 u = y.1 u + y.2.1 e := by
      intro u
      have e1 := h u e
      rw [hLe u] at e1
      linear_combination e1 - (y.1 u + y.2.1 e) * two_eq_zero_zmod2
    have hβ : ∀ v, y.2.1 v = y.1 v + y.2.1 e + y.1 e := by
      intro v
      have e1 := h e v
      rw [heL v] at e1
      linear_combination e1 - hγ v - (y.1 e + y.1 v + y.2.1 e) * two_eq_zero_zmod2
    refine ⟨fun u => y.1 u + y.1 e, ?_, ?_⟩
    · intro u v
      change y.1 (L u v) + y.1 e = (y.1 u + y.1 e) + (y.1 v + y.1 e)
      linear_combination h u v - hβ v - hγ (L u v)
        - (y.1 u + y.1 v + y.1 e + y.2.1 e) * two_eq_zero_zmod2
    · by_contra hall
      have hz : ∀ u, y.1 u + y.1 e = 0 := fun u => by
        by_contra hu
        exact hall ⟨u, hu⟩
      exact hne (by linear_combination hz u1 - hz u2)
  · rintro ⟨φ, hφ, u, hu⟩
    have he : φ e = 0 := by
      have e1 := hφ e e
      rw [heL e] at e1
      linear_combination (-1 : ZMod 2) * e1
    refine ⟨(φ, φ, φ), ?_, u, e, ?_⟩
    · funext p
      change φ p.1 + φ p.2 + φ (L p.1 p.2) = 0
      rw [hφ]
      linear_combination (φ p.1 + φ p.2) * two_eq_zero_zmod2
    · change φ u ≠ φ e
      rw [he]
      exact hu

omit [AddCommGroup G] in
/-- **Theorem 4.34, the exceptional case.**  For a loop of order
`q ≡ 2 (mod 4)` with a nonzero homomorphism to `F_2` (`h(L) ≥ 1`),
`Hull_2 = H_2`. -/
theorem thm434_hom [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2)
    (φ : G → ZMod 2) (hφ : ∀ u v, φ (L u v) = φ u + φ v) (u : G) (hu : φ u ≠ 0) :
    ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      = ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) := by
  obtain ⟨y, hy, u1, u2, hne⟩ :=
    (nonconstant_dep_iff_hom L e hLe heL).mpr ⟨φ, hφ, u, hu⟩
  exact hull_eq_H2_mod_four_two L hrow hcol k hk y hy u1 u2 hne

omit [AddCommGroup G] in
/-- **Theorem 4.34, `q ≡ 2 (mod 4)` and `h(L) = 0`.**  For a loop of order
`q ≡ 2 (mod 4)` whose only homomorphism to `F_2` is zero,
`dim Hull_2 = dim H_2 + 1`. -/
theorem thm434_no_hom [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) (k : ℤ)
    (hk : (Fintype.card G : ℤ) = 4 * k + 2)
    (hno : ∀ φ : G → ZMod 2, (∀ u v, φ (L u v) = φ u + φ v) → ∀ u, φ u = 0) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 1 := by
  refine hull_finrank_H2_mod_four_two L hrow hcol k hk e ?_
  intro y hy u1 u2
  by_contra hne
  obtain ⟨φ, hφ, u, hu⟩ :=
    (nonconstant_dep_iff_hom L e hLe heL).mp ⟨y, hy, u1, u2, hne⟩
  exact hu (hno φ hφ u)

/-! ## Theorem 4.31 as a statement about the subspace `Hull(C_RCD(m))`

Theorems 4.24 and 4.31 were proved for sign functions `f, g, h` and the sum
`T`.  Here the lower bound of Theorem 4.31 is transferred to the subspace
`Hull(C_RCD(m)) ⊆ F_2^{G × G}` of the previous sections.  The weight of a word
`w : G × G → F_2` is written `∑_u ∑_v [w(u,v) ≠ 0]`, an integer.

* `(-1)^{A(u)} (-1)^{B(v)} (-1)^{C(u+v)} = 1 - 2 [w(u,v) ≠ 0]` (`sgn2_mul3`), so
  `T = q² - 2 wt(w)` by `walsh_weight`;
* a triple in the kernel of the parity map has `a ≡ b ≡ c (mod 2)` as integers
  (`bit_sum_parity`).

Result: every nonzero word of `Hull(C_RCD(m))`, `m ≥ 3`, has weight at least
`2q` (`rcd_hull_min_distance`). -/

/-- `(-1)^a (-1)^b (-1)^c = 1 - 2 [a + b + c ≠ 0]` in `F_2`. -/
theorem sgn2_mul3 : ∀ a b c : ZMod 2,
    sgn2 a * sgn2 b * sgn2 c = 1 - 2 * (if a + b + c = 0 then 0 else 1) := by
  decide

omit [AddCommGroup G] in
/-- If `∑ A + ∑ B = 0` in `F_2`, the numbers `a = |A⁻¹(1)|` and `b = |B⁻¹(1)|`
have the same parity. -/
theorem bit_sum_parity [Fintype G] (A B : G → ZMod 2)
    (h : ∑ u, A u + ∑ v, B v = 0) :
    (∑ u, (if A u = 0 then (0 : ℤ) else 1)) % 2
      = (∑ v, (if B v = 0 then (0 : ℤ) else 1)) % 2 := by
  have ea : ((∑ u, (if A u = 0 then (0 : ℤ) else 1) : ℤ) : ZMod 2) = ∑ u, A u := by
    rw [Int.cast_sum]
    exact Finset.sum_congr rfl (fun u _ => bit_cast (A u))
  have eb : ((∑ v, (if B v = 0 then (0 : ℤ) else 1) : ℤ) : ZMod 2) = ∑ v, B v := by
    rw [Int.cast_sum]
    exact Finset.sum_congr rfl (fun v _ => bit_cast (B v))
  have e3 : ((∑ u, (if A u = 0 then (0 : ℤ) else 1)
      - ∑ v, (if B v = 0 then (0 : ℤ) else 1) : ℤ) : ZMod 2) = 0 := by
    rw [Int.cast_sub, ea, eb]
    linear_combination h - (∑ v, B v) * two_eq_zero_zmod2
  have e4 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp e3
  obtain ⟨n, hn⟩ := e4
  push_cast at hn
  omega

omit [AddCommGroup G] in
/-- A word of weight `0` is the zero word. -/
theorem weight_zero [Fintype G] (w : G × G → ZMod 2)
    (h0 : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 0) : w = 0 := by
  have hnn : ∀ u ∈ (Finset.univ : Finset G),
      0 ≤ ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) :=
    fun u _ => Finset.sum_nonneg (fun v _ => by split_ifs <;> norm_num)
  funext p
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp h0 p.1 (Finset.mem_univ _)
  have hnn2 : ∀ v ∈ (Finset.univ : Finset G),
      0 ≤ (if w (p.1, v) = 0 then (0 : ℤ) else 1) :=
    fun v _ => by split_ifs <;> norm_num
  have h2 := (Finset.sum_eq_zero_iff_of_nonneg hnn2).mp h1 p.2 (Finset.mem_univ _)
  by_contra hp
  have hp' : w (p.1, p.2) ≠ 0 := hp
  simp [hp'] at h2

/-- **Theorem 4.31 for the subspace `Hull(C_RCD(m))`, `m ≥ 3`: a word has weight
`0` or at least `2q`.** -/
theorem rcd_hull_weight (m : ℕ) (hm : 3 ≤ m)
    (w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2)
    (hw : w ∈ ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))) :
    ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 0 ∨
      2 * (2 : ℤ) ^ m ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  change ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 0 ∨
    2 * (2 : ℤ) ^ m
      ≤ ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h01 : ∀ a : ZMod 2,
      (if a = 0 then (0 : ℤ) else 1) = 0 ∨ (if a = 0 then (0 : ℤ) else 1) = 1 := by
    decide
  have ww : ∑ u, ∑ v,
      (1 - 2 * (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
      = (Fintype.card (Fin m → ZMod 2) : ℤ) * (Fintype.card (Fin m → ZMod 2) : ℤ)
        - 2 * ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    walsh_weight
      (fun u v => if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
  rw [hcq] at ww
  have eT : ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
      = (2 : ℤ) ^ m * (2 : ℤ) ^ m
        - 2 * ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      sgn2_mul3 (x.1 u) (x.2.1 v) (x.2.2 (u + v))))).trans ww
  have key : (2 : ℤ) ^ m * (2 : ℤ) ^ m
        - ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = 0 ∨
      4 * (2 : ℤ) ^ m ≤ (2 : ℤ) ^ m * (2 : ℤ) ^ m
        - ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) :=
    dyadic_hull_lower_bound m hm
      (fun u => if x.1 u = 0 then (0 : ℤ) else 1)
      (fun v => if x.2.1 v = 0 then (0 : ℤ) else 1)
      (fun t => if x.2.2 t = 0 then (0 : ℤ) else 1)
      (fun u => sgn2 (x.1 u)) (fun v => sgn2 (x.2.1 v)) (fun t => sgn2 (x.2.2 t))
      (fun u => h01 (x.1 u)) (fun v => h01 (x.2.1 v)) (fun t => h01 (x.2.2 t))
      (fun u => sgn2_eq (x.1 u)) (fun v => sgn2_eq (x.2.1 v))
      (fun t => sgn2_eq (x.2.2 t))
      (bit_sum_parity x.1 x.2.1 p1) (bit_sum_parity x.2.1 x.2.2 p2)
  rw [eT] at key
  rcases key with k | k
  · left
    linarith
  · right
    linarith

/-- **Theorem 4.31: `d(Hull(C_RCD(m))) ≥ 2q` for `m ≥ 3`**, as a statement about
the subspace: every nonzero word of the hull has weight at least `2q = 2^{m+1}`. -/
theorem rcd_hull_min_distance (m : ℕ) (hm : 3 ≤ m)
    (w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2)
    (hw : w ∈ ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))))
    (hne : w ≠ 0) :
    2 * (2 : ℤ) ^ m ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  rcases rcd_hull_weight m hm w hw with h0 | h
  · exact absurd (weight_zero w h0) hne
  · exact h

/-! ## Theorems 3.6 and 4.31 for subspaces: `d(C_RCD^⊥) ≥ q`, and the bound `2q` is attained

* The integer weight `∑_u ∑_v [w(u,v) ≠ 0]` is the size of the support
  (`weight_eq_card`).
* Every nonzero word of `C_RCD^⊥ = range wordMap` has weight at least `q`
  (`rcd_dual_min_distance`, from Lemma 3.5).
* For any Latin square, the sum `1_{R_{u1}} + 1_{R_{u2}}` of two rows is a word
  of the hull (`two_rows_mem_hull`) of weight exactly `2q` (`two_rows_weight'`).
  With `rcd_hull_min_distance` this gives `d(Hull(C_RCD(m))) = 2q` for `m ≥ 3`. -/

omit [AddCommGroup G] in
/-- The weight `∑_u ∑_v [w(u,v) ≠ 0]` is the number of cells where `w ≠ 0`. -/
theorem weight_eq_card [Fintype G] (w : G × G → ZMod 2) :
    ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1)
      = ((Finset.univ.filter (fun p : G × G => w p ≠ 0)).card : ℤ) := by
  rw [Finset.card_filter, Nat.cast_sum, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => ?_))
  by_cases c : w (u, v) = 0
  · simp [c]
  · simp [c]

/-- **Theorem 3.6: `d(C_RCD^⊥) ≥ q`**, for the subspace `C_RCD^⊥ = range wordMap`
over an elementary abelian 2-group: every nonzero word has weight at least `q`. -/
theorem rcd_dual_min_distance [Fintype G] (hG : ∀ x : G, x + x = 0)
    (w : G × G → ZMod 2)
    (hw : w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : G => u + v)))
    (hne : w ≠ 0) :
    (Fintype.card G : ℤ) ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  obtain ⟨p, hp⟩ := Function.ne_iff.mp hne
  have h0 : x.1 p.1 + x.2.1 p.2 + x.2.2 (p.1 + p.2) ≠ 0 := hp
  have h : Fintype.card G ≤ (Finset.univ.filter (fun q : G × G =>
      (wordMap (ZMod 2) (fun u v : G => u + v)) x q ≠ 0)).card :=
    card_le_support_binary hG x.1 x.2.1 x.2.2 p.1 p.2 h0
  rw [weight_eq_card (wordMap (ZMod 2) (fun u v : G => u + v) x)]
  exact_mod_cast h

omit [AddCommGroup G] in
/-- The sum of two rows is a word of the hull (`a = 2`, `b = c = 0`). -/
theorem two_rows_mem_hull [Fintype G] [DecidableEq G] (L : G → G → G) (u1 u2 : G) :
    wordMap (ZMod 2) L
        ((fun u => (if u = u1 then 1 else 0) + (if u = u2 then 1 else 0),
          fun _ => 0, fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
      ∈ (LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L) := by
  refine Submodule.mem_map.mpr ⟨_, ?_, rfl⟩
  rw [LinearMap.mem_ker]
  have s1 : ∑ u, (if u = u1 then (1 : ZMod 2) else 0) = 1 := by simp
  have s2 : ∑ u, (if u = u2 then (1 : ZMod 2) else 0) = 1 := by simp
  refine Prod.ext ?_ ?_
  · change ∑ u, ((if u = u1 then (1 : ZMod 2) else 0) + (if u = u2 then 1 else 0))
      + ∑ _v : G, (0 : ZMod 2) = 0
    rw [Finset.sum_add_distrib, s1, s2, Finset.sum_const_zero]
    decide
  · change ∑ _v : G, (0 : ZMod 2) + ∑ _t : G, (0 : ZMod 2) = 0
    rw [Finset.sum_const_zero, add_zero]

omit [AddCommGroup G] in
/-- **Theorem 4.31 (the bound is attained).**  The sum of two distinct rows has
weight exactly `2q`. -/
theorem two_rows_weight' [Fintype G] [DecidableEq G] (L : G → G → G) (u1 u2 : G)
    (hne : u1 ≠ u2) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun u => (if u = u1 then 1 else 0) + (if u = u2 then 1 else 0),
          fun _ => 0, fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = 2 * (Fintype.card G : ℤ) := by
  change ∑ u, ∑ _v : G,
    (if (if u = u1 then (1 : ZMod 2) else 0) + (if u = u2 then 1 else 0) + 0 + 0 = 0
      then (0 : ℤ) else 1) = 2 * (Fintype.card G : ℤ)
  have e : ∀ u, ∑ _v : G,
      (if (if u = u1 then (1 : ZMod 2) else 0) + (if u = u2 then 1 else 0) + 0 + 0 = 0
        then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ)
        * ((if u = u1 then (1 : ℤ) else 0) + (if u = u2 then 1 else 0)) := by
    intro u
    have c : (if (if u = u1 then (1 : ZMod 2) else 0) + (if u = u2 then 1 else 0)
          + 0 + 0 = 0 then (0 : ℤ) else 1)
        = (if u = u1 then (1 : ℤ) else 0) + (if u = u2 then 1 else 0) := by
      by_cases c1 : u = u1
      · have c2 : ¬ (u = u2) := fun c2 => hne (c1.symm.trans c2)
        have a1 : (if u = u1 then (1 : ZMod 2) else 0) = 1 := by simp [c1]
        have a2 : (if u = u2 then (1 : ZMod 2) else 0) = 0 := by simp [c2]
        have b1 : (if u = u1 then (1 : ℤ) else 0) = 1 := by simp [c1]
        have b2 : (if u = u2 then (1 : ℤ) else 0) = 0 := by simp [c2]
        rw [a1, a2, b1, b2]
        simp
      · have a1 : (if u = u1 then (1 : ZMod 2) else 0) = 0 := by simp [c1]
        have b1 : (if u = u1 then (1 : ℤ) else 0) = 0 := by simp [c1]
        by_cases c2 : u = u2
        · have a2 : (if u = u2 then (1 : ZMod 2) else 0) = 1 := by simp [c2]
          have b2 : (if u = u2 then (1 : ℤ) else 0) = 1 := by simp [c2]
          rw [a1, a2, b1, b2]
          simp
        · have a2 : (if u = u2 then (1 : ZMod 2) else 0) = 0 := by simp [c2]
          have b2 : (if u = u2 then (1 : ℤ) else 0) = 0 := by simp [c2]
          rw [a1, a2, b1, b2]
          simp
    rw [c]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have s : ∑ u, ((if u = u1 then (1 : ℤ) else 0) + (if u = u2 then 1 else 0)) = 2 := by
    rw [Finset.sum_add_distrib]
    simp
  rw [Finset.sum_congr rfl (fun u _ => e u), ← Finset.mul_sum, s]
  ring

/-! ## Lemma 2.5 for the net of a Latin square: `C_L = (range wordMap)^⊥`

A vector `x : G × G → F` lies in `C_L` when it satisfies the row, column and
symbol checks.  We show that this holds if and only if `x` is orthogonal, for
the standard inner product `⟨x, w⟩ = ∑_u ∑_v x(u,v) w(u,v)`, to every word of
`range (wordMap F L)`, the span of the lines.  So `C_L` and the code spanned by
the lines are duals of one another, as used throughout Section 4. -/

omit [AddCommGroup G] in
/-- **Lemma 2.5 (`C_L = ⟨lines⟩^⊥`).** -/
theorem code_iff_orth_lines [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (x : G × G → F) :
    ((∀ u, ∑ v, x (u, v) = 0) ∧ (∀ v, ∑ u, x (u, v) = 0) ∧
        (∀ t, ∑ u, ∑ v, (if L u v = t then x (u, v) else 0) = 0))
      ↔ ∀ w ∈ LinearMap.range (wordMap F L), ∑ u, ∑ v, x (u, v) * w (u, v) = 0 := by
  constructor
  · rintro ⟨hr, hc, hs⟩ w hw
    obtain ⟨y, rfl⟩ := LinearMap.mem_range.mp hw
    have hA : ∑ u, ∑ v, x (u, v) * y.1 u = 0 :=
      Finset.sum_eq_zero (fun u _ => by rw [← Finset.sum_mul, hr u, zero_mul])
    have hB : ∑ v, ∑ u, x (u, v) * y.2.1 v = 0 :=
      Finset.sum_eq_zero (fun v _ => by rw [← Finset.sum_mul, hc v, zero_mul])
    have hB' : ∑ u, ∑ v, x (u, v) * y.2.1 v = 0 := Finset.sum_comm.trans hB
    have eC : ∀ u v, x (u, v) * y.2.2 (L u v)
        = ∑ t, (if L u v = t then x (u, v) else 0) * y.2.2 t := by
      intro u v
      simp
    have e2 : ∀ t, ∑ u, ∑ v, (if L u v = t then x (u, v) else 0) * y.2.2 t
        = (∑ u, ∑ v, (if L u v = t then x (u, v) else 0)) * y.2.2 t := by
      intro t
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl (fun u _ => by rw [Finset.sum_mul])
    have hC : ∑ u, ∑ v, x (u, v) * y.2.2 (L u v) = 0 :=
      calc ∑ u, ∑ v, x (u, v) * y.2.2 (L u v)
          = ∑ u, ∑ v, ∑ t, (if L u v = t then x (u, v) else 0) * y.2.2 t :=
            Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => eC u v))
        _ = ∑ u, ∑ t, ∑ v, (if L u v = t then x (u, v) else 0) * y.2.2 t :=
            Finset.sum_congr rfl (fun u _ => Finset.sum_comm)
        _ = ∑ t, ∑ u, ∑ v, (if L u v = t then x (u, v) else 0) * y.2.2 t :=
            Finset.sum_comm
        _ = 0 := Finset.sum_eq_zero (fun t _ => by rw [e2 t, hs t, zero_mul])
    have split : ∑ u, ∑ v, x (u, v) * (wordMap F L y) (u, v)
        = ∑ u, ∑ v, x (u, v) * y.1 u + ∑ u, ∑ v, x (u, v) * y.2.1 v
          + ∑ u, ∑ v, x (u, v) * y.2.2 (L u v) := by
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun u _ => ?_)
      rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl (fun v _ => ?_)
      change x (u, v) * (y.1 u + y.2.1 v + y.2.2 (L u v))
        = x (u, v) * y.1 u + x (u, v) * y.2.1 v + x (u, v) * y.2.2 (L u v)
      ring
    rw [split, hA, hB', hC, add_zero, add_zero]
  · intro hw
    refine ⟨fun u0 => ?_, fun v0 => ?_, fun t0 => ?_⟩
    · have h := hw (wordMap F L (fun u => if u = u0 then 1 else 0, fun _ => 0, fun _ => 0))
        (LinearMap.mem_range_self _ _)
      have h' : ∑ u, ∑ v, x (u, v) * ((if u = u0 then (1 : F) else 0) + 0 + 0) = 0 := h
      have e : ∀ u, ∑ v, x (u, v) * ((if u = u0 then (1 : F) else 0) + 0 + 0)
          = if u = u0 then ∑ v, x (u, v) else 0 := by
        intro u
        by_cases c : u = u0
        · have a : (if u = u0 then (1 : F) else 0) = 1 := by simp [c]
          have b : (if u = u0 then ∑ v, x (u, v) else 0) = ∑ v, x (u, v) := by simp [c]
          rw [a, b]
          exact Finset.sum_congr rfl (fun v _ => by ring)
        · have a : (if u = u0 then (1 : F) else 0) = 0 := by simp [c]
          have b : (if u = u0 then ∑ v, x (u, v) else 0) = 0 := by simp [c]
          rw [a, b]
          exact Finset.sum_eq_zero (fun v _ => by ring)
      rw [Finset.sum_congr rfl (fun u _ => e u)] at h'
      simpa using h'
    · have h := hw (wordMap F L (fun _ => 0, fun v => if v = v0 then 1 else 0, fun _ => 0))
        (LinearMap.mem_range_self _ _)
      have h' : ∑ u, ∑ v, x (u, v) * (0 + (if v = v0 then (1 : F) else 0) + 0) = 0 := h
      have e : ∀ u, ∑ v, x (u, v) * (0 + (if v = v0 then (1 : F) else 0) + 0)
          = x (u, v0) := by
        intro u
        simp
      rw [Finset.sum_congr rfl (fun u _ => e u)] at h'
      exact h'
    · have h := hw (wordMap F L (fun _ => 0, fun _ => 0, fun t => if t = t0 then 1 else 0))
        (LinearMap.mem_range_self _ _)
      have h' : ∑ u, ∑ v, x (u, v) * (0 + 0 + (if L u v = t0 then (1 : F) else 0)) = 0 := h
      refine Eq.trans ?_ h'
      refine Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => ?_))
      by_cases c : L u v = t0
      · simp [c]
      · simp [c]

/-! ## Theorem 4.24 for the subspace `C_RCD(m)^⊥`: the words of weight `q` are the lines

The classification `dyadic_weight_q` (in terms of sign functions) is
transferred to the subspace `C_RCD(m)^⊥ = range wordMap`: for `m ≥ 3`, a word of
weight `q` is the indicator function of a dyadic diagonal, of a column or of a
row (`rcd_dual_weight_q`).  The global sign `δ` of `dyadic_weight_q` is `+1`,
because `∑ (-1)^{w} = q (q - 2) > 0` (the complement of a line has weight
`q² - q`). -/

/-- `(-1)^a (-1)^b (-1)^c = -1` forces `a + b + c = 1` in `F_2`. -/
theorem sgn2_neg_one : ∀ a b c : ZMod 2,
    sgn2 a * sgn2 b * sgn2 c = -1 → a + b + c = 1 := by
  decide

/-- `(-1)^a (-1)^b (-1)^c = 1` forces `a + b + c = 0` in `F_2`. -/
theorem sgn2_pos_one : ∀ a b c : ZMod 2,
    sgn2 a * sgn2 b * sgn2 c = 1 → a + b + c = 0 := by
  decide

omit [AddCommGroup G] in
/-- `∑_t ε(t) = q - 2` if `ε = -1` at one point and `1` elsewhere. -/
theorem sum_one_marked [Fintype G] [DecidableEq G] (t0 : G) :
    ∑ t, (if t = t0 then (-1 : ℤ) else 1) = (Fintype.card G : ℤ) - 2 := by
  have e : ∀ t, (if t = t0 then (-1 : ℤ) else 1)
      = 1 - 2 * (if t = t0 then 1 else 0) := by
    intro t
    by_cases c : t = t0
    · simp [c]
    · simp [c]
  have s1 : ∑ t, (if t = t0 then (1 : ℤ) else 0) = 1 := by simp
  rw [Finset.sum_congr rfl (fun t _ => e t), Finset.sum_sub_distrib,
    ← Finset.mul_sum, s1]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

/-- The sign function of a diagonal has sum `q (q - 2)`. -/
theorem diag_sign_sum [Fintype G] [DecidableEq G] (t : G) :
    ∑ u : G, ∑ v : G, (if u + v = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
  have e : ∀ u : G, ∑ v : G, (if u + v = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) - 2 := by
    intro u
    have e1 : ∑ v : G, (if u + v = t then (-1 : ℤ) else 1)
        = ∑ s : G, (if s = t then (-1 : ℤ) else 1) :=
      (dyadic_row_bijective u).sum_comp (fun s => if s = t then (-1 : ℤ) else 1)
    rw [e1, sum_one_marked t]
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

omit [AddCommGroup G] in
/-- The sign function of a column has sum `q (q - 2)`. -/
theorem col_sign_sum [Fintype G] [DecidableEq G] (t : G) :
    ∑ _u : G, ∑ v : G, (if v = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
  have e : ∀ _u : G, ∑ v : G, (if v = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) - 2 := fun _ => sum_one_marked t
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

omit [AddCommGroup G] in
/-- The sign function of a row has sum `q (q - 2)`. -/
theorem row_sign_sum [Fintype G] [DecidableEq G] (t : G) :
    ∑ u : G, ∑ _v : G, (if u = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) * ((Fintype.card G : ℤ) - 2) := by
  have e : ∀ u : G, ∑ _v : G, (if u = t then (-1 : ℤ) else 1)
      = (Fintype.card G : ℤ) * (if u = t then (-1 : ℤ) else 1) := by
    intro u
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [Finset.sum_congr rfl (fun u _ => e u), ← Finset.mul_sum, sum_one_marked t]

/-- **Theorem 4.24 for the subspace `C_RCD(m)^⊥`, `m ≥ 3`.**  A word of weight
`q = 2^m` is the indicator function of a dyadic diagonal, of a column or of a
row. -/
theorem rcd_dual_weight_q (m : ℕ) (hm : 3 ≤ m)
    (w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2)
    (hw : w ∈ LinearMap.range
      (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))
    (hq : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m) :
    ∃ t : (Fin m → ZMod 2),
      (∀ u v, w (u, v) = if u + v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if u = t then 1 else 0) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  have hcq : (Fintype.card (Fin m → ZMod 2) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h8 : (8 : ℤ) ≤ (2 : ℤ) ^ m :=
    calc (8 : ℤ) = (2 : ℤ) ^ 3 := by norm_num
      _ ≤ (2 : ℤ) ^ m := by
        exact_mod_cast Nat.pow_le_pow_right (show 0 < 2 by norm_num) hm
  have hq' : ∑ u, ∑ v,
        (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
        = (Fintype.card (Fin m → ZMod 2) : ℤ) := (hq.trans hcq.symm)
  have ww : ∑ u, ∑ v, (1 - 2 *
        (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
      = (Fintype.card (Fin m → ZMod 2) : ℤ) * (Fintype.card (Fin m → ZMod 2) : ℤ)
        - 2 * ∑ u, ∑ v,
        (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    walsh_weight (fun u v => (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
  have hT : ∑ u, ∑ v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
        = (Fintype.card (Fin m → ZMod 2) : ℤ) * ((Fintype.card (Fin m → ZMod 2) : ℤ) - 2) := by
    have e : ∑ u, ∑ v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = ∑ u, ∑ v, (1 - 2 *
        (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)) :=
      Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
        sgn2_mul3 (x.1 u) (x.2.1 v) (x.2.2 (u + v))))
    rw [e, ww, hq']
    ring
  have hQ : 0 <
      (Fintype.card (Fin m → ZMod 2) : ℤ) * ((Fintype.card (Fin m → ZMod 2) : ℤ) - 2) := by
    rw [hcq]
    exact mul_pos (by linarith) (by linarith)
  obtain ⟨δ, t, hδ, hcases⟩ := dyadic_weight_q m hm
    (fun u => sgn2 (x.1 u)) (fun v => sgn2 (x.2.1 v)) (fun s => sgn2 (x.2.2 s))
    (fun u => sgn2_pm (x.1 u)) (fun v => sgn2_pm (x.2.1 v))
    (fun s => sgn2_pm (x.2.2 s))
    (by
      rw [← hcq]
      exact hT)
  have hc : (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = δ * (if u + v = t then -1 else 1)) ∨
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = δ * (if v = t then -1 else 1)) ∨
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = δ * (if u = t then -1 else 1))
    := hcases
  have fin : ∀ P : (Fin m → ZMod 2) → (Fin m → ZMod 2) → ℤ,
      (∑ u, ∑ v, P u v
        = (Fintype.card (Fin m → ZMod 2) : ℤ) * ((Fintype.card (Fin m → ZMod 2) : ℤ) - 2)) →
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = δ * P u v) → δ = 1 := by
    intro P hP hpP
    have e : ∑ u, ∑ v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
        = δ * ((Fintype.card (Fin m → ZMod 2) : ℤ)
            * ((Fintype.card (Fin m → ZMod 2) : ℤ) - 2)) := by
      rw [← hP, Finset.mul_sum]
      refine Finset.sum_congr rfl (fun u _ => ?_)
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl (fun v _ => hpP u v)
    rcases hδ with d | d
    · exact d
    · exfalso
      rw [hT, d] at e
      linarith [hQ]
  refine ⟨t, ?_⟩
  rcases hc with hp | hp | hp
  · have hd : δ = 1 :=
      fin (fun u v => if u + v = t then (-1 : ℤ) else 1) (diag_sign_sum t) hp
    left
    intro u v
    have hp' := hp u v
    rw [hd, one_mul] at hp'
    by_cases c : u + v = t
    · have e1 : (if u + v = t then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if u + v = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if u + v = t then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if u + v = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r
  · have hd : δ = 1 :=
      fin (fun u v => if v = t then (-1 : ℤ) else 1) (col_sign_sum t) hp
    right
    left
    intro u v
    have hp' := hp u v
    rw [hd, one_mul] at hp'
    by_cases c : v = t
    · have e1 : (if v = t then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if v = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if v = t then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if v = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r
  · have hd : δ = 1 :=
      fin (fun u v => if u = t then (-1 : ℤ) else 1) (row_sign_sum t) hp
    right
    right
    intro u v
    have hp' := hp u v
    rw [hd, one_mul] at hp'
    by_cases c : u = t
    · have e1 : (if u = t then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if u = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if u = t then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if u = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r

/-! ## Theorem 4.31 for the subspace `Hull(C_RCD(m))`: the words of weight `2q`

The classification `dyadic_hull_min_words_all` (in terms of sign functions) is
transferred to the subspace `Hull(C_RCD(m))`: for `m ≥ 3`, a word of the hull of
weight `2q` is the indicator function of the union of two dyadic diagonals, of
two columns or of two rows (`rcd_hull_weight_2q`).  With
`rcd_hull_min_distance`, `two_rows_mem_hull` and `two_rows_weight'` this is
Theorem 4.31 for `m ≥ 3` in the language of subspaces. -/

/-- **Theorem 4.31 for the subspace `Hull(C_RCD(m))`, `m ≥ 3`.**  A word of the
hull of weight `2q = 2^{m+1}` is the sum of two parallel lines. -/
theorem rcd_hull_weight_2q (m : ℕ) (hm : 3 ≤ m)
    (w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2)
    (hw : w ∈ ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))))
    (hq : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 2 * (2 : ℤ) ^ m) :
    ∃ t t' : (Fin m → ZMod 2), t ≠ t' ∧
      ((∀ u v, w (u, v) = if u + v = t ∨ u + v = t' then 1 else 0) ∨
        (∀ u v, w (u, v) = if v = t ∨ v = t' then 1 else 0) ∨
        (∀ u v, w (u, v) = if u = t ∨ u = t' then 1 else 0)) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have h01 : ∀ a : ZMod 2,
      (if a = 0 then (0 : ℤ) else 1) = 0 ∨ (if a = 0 then (0 : ℤ) else 1) = 1 := by
    decide
  have hq' : ∑ u, ∑ v,
      (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
      = 2 * (2 : ℤ) ^ m := hq
  have ww : ∑ u, ∑ v,
      (1 - 2 * (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
      = (Fintype.card (Fin m → ZMod 2) : ℤ) * (Fintype.card (Fin m → ZMod 2) : ℤ)
        - 2 * ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    walsh_weight
      (fun u v => (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
  rw [hcq] at ww
  have hT : ∑ u, ∑ v,
      sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
      = (2 : ℤ) ^ m * ((2 : ℤ) ^ m - 4) := by
    have e : ∑ u, ∑ v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
        = ∑ u, ∑ v,
          (1 - 2 * (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)) :=
      Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
        sgn2_mul3 (x.1 u) (x.2.1 v) (x.2.2 (u + v))))
    rw [e, ww, hq']
    ring
  obtain ⟨t, t', hne, hcases⟩ := dyadic_hull_min_words_all m hm
    (fun u => if x.1 u = 0 then (0 : ℤ) else 1)
    (fun v => if x.2.1 v = 0 then (0 : ℤ) else 1)
    (fun s => if x.2.2 s = 0 then (0 : ℤ) else 1)
    (fun u => sgn2 (x.1 u)) (fun v => sgn2 (x.2.1 v)) (fun s => sgn2 (x.2.2 s))
    (fun u => h01 (x.1 u)) (fun v => h01 (x.2.1 v)) (fun s => h01 (x.2.2 s))
    (fun u => sgn2_eq (x.1 u)) (fun v => sgn2_eq (x.2.1 v))
    (fun s => sgn2_eq (x.2.2 s))
    (bit_sum_parity x.1 x.2.1 p1) (bit_sum_parity x.2.1 x.2.2 p2) hT
  have hc :
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
          = if u + v = t ∨ u + v = t' then -1 else 1) ∨
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
          = if v = t ∨ v = t' then -1 else 1) ∨
      (∀ u v,
        sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
          = if u = t ∨ u = t' then -1 else 1) :=
    hcases
  refine ⟨t, t', hne, ?_⟩
  rcases hc with hp | hp | hp
  · left
    intro u v
    have hp' := hp u v
    by_cases c : u + v = t ∨ u + v = t'
    · have e1 : (if u + v = t ∨ u + v = t' then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if u + v = t ∨ u + v = t' then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if u + v = t ∨ u + v = t' then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if u + v = t ∨ u + v = t' then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r
  · right
    left
    intro u v
    have hp' := hp u v
    by_cases c : v = t ∨ v = t'
    · have e1 : (if v = t ∨ v = t' then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if v = t ∨ v = t' then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if v = t ∨ v = t' then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if v = t ∨ v = t' then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r
  · right
    right
    intro u v
    have hp' := hp u v
    by_cases c : u = t ∨ u = t'
    · have e1 : (if u = t ∨ u = t' then (-1 : ℤ) else 1) = -1 := by simp [c]
      have e2 : (if u = t ∨ u = t' then (1 : ZMod 2) else 0) = 1 := by simp [c]
      rw [e2]
      have r := sgn2_neg_one _ _ _ (hp'.trans e1)
      exact r
    · have e1 : (if u = t ∨ u = t' then (-1 : ℤ) else 1) = 1 := by simp [c]
      have e2 : (if u = t ∨ u = t' then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e2]
      have r := sgn2_pos_one _ _ _ (hp'.trans e1)
      exact r

/-! ## Theorem 3.2: `d(C_RC^⊥) = q` and the words of weight `q` are the rows and columns

A word of `C_RC^⊥` is `F(u,v) = A(u) + B(v)` over `F_2`.  With `a = |A⁻¹(1)|`
and `b = |B⁻¹(1)|` its weight is `a (q - b) + (q - a) b` (`rc_weight_formula`).
For `q ≥ 3` this is `0` only for `(a, b) = (0, 0), (q, q)` (the zero word), it
is at least `q` otherwise, and it equals `q` exactly for
`(a, b) = (1, 0), (0, 1), (q - 1, q), (q, q - 1)` (`rc_weight_cases`), i.e. for
a row or a column.  Hence for the subspace `C_RC^⊥ = range rcWordMap`:
every nonzero word has weight at least `q` (`rc_dual_min_distance`) and a word
of weight `q` is a row or a column (`rc_dual_weight_q`). -/

/-- The integer `[x ≠ 0]` for `x ∈ F_2`. -/
def bit2 (x : ZMod 2) : ℤ := if x = 0 then 0 else 1

theorem bit2_01 : ∀ a : ZMod 2, bit2 a = 0 ∨ bit2 a = 1 := by decide

theorem bit2_zero : ∀ a : ZMod 2, bit2 a = 0 → a = 0 := by decide

theorem bit2_one : ∀ a : ZMod 2, bit2 a = 1 → a = 1 := by decide

theorem bit2_compl : ∀ a : ZMod 2, bit2 (a + 1) = 1 - bit2 a := by decide

theorem bit2_add : ∀ a b : ZMod 2,
    bit2 (a + b) = bit2 a * (1 - bit2 b) + (1 - bit2 a) * bit2 b := by
  decide

theorem add_one_zero : ∀ a : ZMod 2, a + 1 = 0 → a = 1 := by decide

theorem add_one_one : ∀ a : ZMod 2, a + 1 = 1 → a = 0 := by decide

/-- `c = 0`, or `q c ≥ q` with equality only for `c = 1`. -/
theorem mul_q_cases (q c : ℤ) (hq : 3 ≤ q) (h0 : 0 ≤ c) :
    c = 0 ∨ (q ≤ q * c ∧ (q * c = q → c = 1)) := by
  rcases eq_or_lt_of_le h0 with h | h
  · left
    exact h.symm
  · right
    refine ⟨?_, ?_⟩
    · have h1 : q * 1 ≤ q * c := mul_le_mul_of_nonneg_left (by omega) (by omega)
      linarith
    · intro e
      have e' : q * (c - 1) = 0 := by linarith
      rcases mul_eq_zero.mp e' with h' | h'
      · omega
      · omega

/-- The arithmetic of Theorem 3.2: the values of `a (q - b) + (q - a) b`. -/
theorem rc_weight_cases (a b q : ℤ) (hq : 3 ≤ q) (ha0 : 0 ≤ a) (haq : a ≤ q)
    (hb0 : 0 ≤ b) (hbq : b ≤ q) :
    (a = 0 ∧ b = 0) ∨ (a = q ∧ b = q) ∨
      (q ≤ a * (q - b) + (q - a) * b ∧
        (a * (q - b) + (q - a) * b = q →
          (a = 1 ∧ b = 0) ∨ (a = 0 ∧ b = 1) ∨ (a = q - 1 ∧ b = q) ∨
            (a = q ∧ b = q - 1))) := by
  have hA : a = 0 ∨ a = q ∨ (1 ≤ a ∧ a ≤ q - 1) := by omega
  have hB : b = 0 ∨ b = q ∨ (1 ≤ b ∧ b ≤ q - 1) := by omega
  rcases hA with ha | ha | ⟨ha1, ha2⟩
  · have eW : a * (q - b) + (q - a) * b = q * b := by
      rw [ha]
      ring
    rw [eW]
    rcases mul_q_cases q b hq hb0 with hb | ⟨h1, h2⟩
    · left
      exact ⟨ha, hb⟩
    · right
      right
      exact ⟨h1, fun e => Or.inr (Or.inl ⟨ha, h2 e⟩)⟩
  · have eW : a * (q - b) + (q - a) * b = q * (q - b) := by
      rw [ha]
      ring
    rw [eW]
    rcases mul_q_cases q (q - b) hq (by omega) with hb | ⟨h1, h2⟩
    · right
      left
      exact ⟨ha, by omega⟩
    · right
      right
      refine ⟨h1, fun e => Or.inr (Or.inr (Or.inr ⟨ha, ?_⟩))⟩
      have r := h2 e
      omega
  · rcases hB with hb | hb | ⟨hb1, hb2⟩
    · have eW : a * (q - b) + (q - a) * b = q * a := by
        rw [hb]
        ring
      rw [eW]
      rcases mul_q_cases q a hq ha0 with h | ⟨h1, h2⟩
      · exfalso
        omega
      · right
        right
        exact ⟨h1, fun e => Or.inl ⟨h2 e, hb⟩⟩
    · have eW : a * (q - b) + (q - a) * b = q * (q - a) := by
        rw [hb]
        ring
      rw [eW]
      rcases mul_q_cases q (q - a) hq (by omega) with h | ⟨h1, h2⟩
      · exfalso
        omega
      · right
        right
        refine ⟨h1, fun e => Or.inr (Or.inr (Or.inl ⟨?_, hb⟩))⟩
        have r := h2 e
        omega
    · right
      right
      have p1 := mul_nonneg (show 0 ≤ a - 1 by omega) (show 0 ≤ q - b - 1 by omega)
      have p2 := mul_nonneg (show 0 ≤ q - a - 1 by omega) (show 0 ≤ b - 1 by omega)
      have hW : 2 * q - 2 ≤ a * (q - b) + (q - a) * b := by nlinarith [p1, p2]
      refine ⟨by linarith, fun e => ?_⟩
      exfalso
      linarith

omit [AddCommGroup G] in
/-- A `0/1` function with sum `1` is the indicator of a point. -/
theorem count_one_point [Fintype G] (β : G → ℤ)
    (hβ : ∀ u, β u = 0 ∨ β u = 1) (hsum : ∑ u, β u = 1) :
    ∃ t, β t = 1 ∧ ∀ u, u ≠ t → β u = 0 := by
  classical
  have hex : ∃ t, β t = 1 := by
    by_contra hno
    have hz : ∀ u, β u = 0 := by
      intro u
      rcases hβ u with h | h
      · exact h
      · exact absurd ⟨u, h⟩ hno
    have h0 : ∑ u, β u = 0 := Finset.sum_eq_zero (fun u _ => hz u)
    linarith
  obtain ⟨t, ht⟩ := hex
  refine ⟨t, ht, fun u hu => ?_⟩
  have hsplit := Finset.add_sum_erase Finset.univ β (Finset.mem_univ t)
  have herase : ∑ x ∈ Finset.univ.erase t, β x = 0 := by linarith
  have hnn : ∀ x ∈ Finset.univ.erase t, 0 ≤ β x := by
    intro x _
    rcases hβ x with h | h <;> omega
  exact (Finset.sum_eq_zero_iff_of_nonneg hnn).mp herase u
    (Finset.mem_erase.mpr ⟨hu, Finset.mem_univ u⟩)

omit [AddCommGroup G] in
/-- `0 ≤ a ≤ q` for `a = |A⁻¹(1)|`. -/
theorem bit2_sum_bounds [Fintype G] (A : G → ZMod 2) :
    0 ≤ ∑ u, bit2 (A u) ∧ ∑ u, bit2 (A u) ≤ (Fintype.card G : ℤ) := by
  have h01 : ∀ u, 0 ≤ bit2 (A u) ∧ bit2 (A u) ≤ 1 := by
    intro u
    rcases bit2_01 (A u) with h | h <;> omega
  refine ⟨Finset.sum_nonneg (fun u _ => (h01 u).1), ?_⟩
  have h1 : ∑ u, bit2 (A u) ≤ ∑ _u : G, (1 : ℤ) :=
    Finset.sum_le_sum (fun u _ => (h01 u).2)
  have e1 : ∑ _u : G, (1 : ℤ) = (Fintype.card G : ℤ) := by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  exact h1.trans_eq e1

omit [AddCommGroup G] in
/-- `a = 0` means `A = 0`. -/
theorem all_zero_of_sum [Fintype G] (A : G → ZMod 2) (h : ∑ u, bit2 (A u) = 0) :
    ∀ u, A u = 0 := by
  intro u
  have hnn : ∀ x ∈ (Finset.univ : Finset G), 0 ≤ bit2 (A x) := by
    intro x _
    rcases bit2_01 (A x) with h' | h' <;> omega
  exact bit2_zero _ ((Finset.sum_eq_zero_iff_of_nonneg hnn).mp h u (Finset.mem_univ u))

omit [AddCommGroup G] in
/-- `|(A + 1)⁻¹(1)| = q - a`. -/
theorem compl_sum [Fintype G] (A : G → ZMod 2) :
    ∑ u, bit2 (A u + 1) = (Fintype.card G : ℤ) - ∑ u, bit2 (A u) := by
  rw [Finset.sum_congr rfl (fun u _ => bit2_compl (A u)), Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

omit [AddCommGroup G] in
/-- `a = q` means `A = 1`. -/
theorem all_one_of_sum [Fintype G] (A : G → ZMod 2)
    (h : ∑ u, bit2 (A u) = (Fintype.card G : ℤ)) : ∀ u, A u = 1 := by
  intro u
  have hs : ∑ u, bit2 (A u + 1) = 0 := by
    rw [compl_sum A, h, sub_self]
  have r : A u + 1 = 0 := all_zero_of_sum (fun u => A u + 1) hs u
  exact add_one_zero _ r

omit [AddCommGroup G] in
/-- `a = 1` means that `A` is the indicator of a point. -/
theorem point_of_sum_one [Fintype G] [DecidableEq G] (A : G → ZMod 2)
    (h : ∑ u, bit2 (A u) = 1) : ∃ t, ∀ u, A u = if u = t then 1 else 0 := by
  obtain ⟨t, ht, hrest⟩ :=
    count_one_point (fun u => bit2 (A u)) (fun u => bit2_01 (A u)) h
  have ht' : bit2 (A t) = 1 := ht
  refine ⟨t, fun u => ?_⟩
  by_cases c : u = t
  · have e : (if u = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
    rw [e, c]
    exact bit2_one _ ht'
  · have e : (if u = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
    have r : bit2 (A u) = 0 := hrest u c
    rw [e]
    exact bit2_zero _ r

omit [AddCommGroup G] in
/-- `a = q - 1` means that `A` is the indicator of the complement of a point. -/
theorem copoint_of_sum [Fintype G] [DecidableEq G] (A : G → ZMod 2)
    (h : ∑ u, bit2 (A u) = (Fintype.card G : ℤ) - 1) :
    ∃ t, ∀ u, A u = if u = t then 0 else 1 := by
  have hs : ∑ u, bit2 (A u + 1) = 1 := by
    rw [compl_sum A, h]
    ring
  obtain ⟨t, ht⟩ := point_of_sum_one (fun u => A u + 1) hs
  refine ⟨t, fun u => ?_⟩
  have r : A u + 1 = if u = t then 1 else 0 := ht u
  by_cases c : u = t
  · have e1 : (if u = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
    have e2 : (if u = t then (0 : ZMod 2) else 1) = 0 := by simp [c]
    rw [e1] at r
    rw [e2]
    exact add_one_one _ r
  · have e1 : (if u = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
    have e2 : (if u = t then (0 : ZMod 2) else 1) = 1 := by simp [c]
    rw [e1] at r
    rw [e2]
    exact add_one_zero _ r

omit [AddCommGroup G] in
/-- **Theorem 3.2 (weight formula).**  `wt(A(u) + B(v)) = a (q - b) + (q - a) b`. -/
theorem rc_weight_formula [Fintype G] (A B : G → ZMod 2) :
    ∑ u, ∑ v, bit2 (A u + B v)
      = (∑ u, bit2 (A u)) * ((Fintype.card G : ℤ) - ∑ v, bit2 (B v))
        + ((Fintype.card G : ℤ) - ∑ u, bit2 (A u)) * (∑ v, bit2 (B v)) := by
  have e3 : ∀ C : G → ZMod 2,
      ∑ v, (1 - bit2 (C v)) = (Fintype.card G : ℤ) - ∑ v, bit2 (C v) := by
    intro C
    rw [Finset.sum_sub_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  rw [← e3 B, ← e3 A, Finset.sum_mul_sum, Finset.sum_mul_sum,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun u _ => ?_)
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun v _ => bit2_add (A u) (B v))

omit [AddCommGroup G] in
/-- **Theorem 3.2 for the functions `A, B`.**  Either `A(u) + B(v)` is the zero
word, or its weight is at least `q`, with equality only for a row or a
column. -/
theorem rc_dual_core [Fintype G] [DecidableEq G] (hq3 : 3 ≤ Fintype.card G)
    (A B : G → ZMod 2) :
    (∀ u v, A u + B v = 0) ∨
      ((Fintype.card G : ℤ) ≤ ∑ u, ∑ v, bit2 (A u + B v) ∧
        (∑ u, ∑ v, bit2 (A u + B v) = (Fintype.card G : ℤ) →
          ∃ t, (∀ u v, A u + B v = if u = t then 1 else 0) ∨
            (∀ u v, A u + B v = if v = t then 1 else 0))) := by
  have hq : (3 : ℤ) ≤ (Fintype.card G : ℤ) := by exact_mod_cast hq3
  obtain ⟨a0, aq⟩ := bit2_sum_bounds A
  obtain ⟨b0, bq⟩ := bit2_sum_bounds B
  rcases rc_weight_cases (∑ u, bit2 (A u)) (∑ v, bit2 (B v)) (Fintype.card G : ℤ) hq a0 aq b0 bq
    with ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨h1, h2⟩
  · left
    intro u v
    rw [all_zero_of_sum A ha u, all_zero_of_sum B hb v, add_zero]
  · left
    intro u v
    rw [all_one_of_sum A ha u, all_one_of_sum B hb v]
    decide
  · right
    rw [rc_weight_formula A B]
    refine ⟨h1, fun e => ?_⟩
    rcases h2 e with ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩ | ⟨ha, hb⟩
    · obtain ⟨t, ht⟩ := point_of_sum_one A ha
      refine ⟨t, Or.inl (fun u v => ?_)⟩
      rw [ht u, all_zero_of_sum B hb v, add_zero]
    · obtain ⟨t, ht⟩ := point_of_sum_one B hb
      refine ⟨t, Or.inr (fun u v => ?_)⟩
      rw [all_zero_of_sum A ha u, ht v, zero_add]
    · obtain ⟨t, ht⟩ := copoint_of_sum A ha
      refine ⟨t, Or.inl (fun u v => ?_)⟩
      rw [ht u, all_one_of_sum B hb v]
      by_cases c : u = t
      · have e1 : (if u = t then (0 : ZMod 2) else 1) = 0 := by simp [c]
        have e2 : (if u = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
        rw [e1, e2]
        decide
      · have e1 : (if u = t then (0 : ZMod 2) else 1) = 1 := by simp [c]
        have e2 : (if u = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
        rw [e1, e2]
        decide
    · obtain ⟨t, ht⟩ := copoint_of_sum B hb
      refine ⟨t, Or.inr (fun u v => ?_)⟩
      rw [all_one_of_sum A ha u, ht v]
      by_cases c : v = t
      · have e1 : (if v = t then (0 : ZMod 2) else 1) = 0 := by simp [c]
        have e2 : (if v = t then (1 : ZMod 2) else 0) = 1 := by simp [c]
        rw [e1, e2]
        decide
      · have e1 : (if v = t then (0 : ZMod 2) else 1) = 1 := by simp [c]
        have e2 : (if v = t then (1 : ZMod 2) else 0) = 0 := by simp [c]
        rw [e1, e2]
        decide

omit [AddCommGroup G] in
/-- **Theorem 3.2: `d(C_RC^⊥) ≥ q`** (`q ≥ 3`), for the subspace
`C_RC^⊥ = range rcWordMap`. -/
theorem rc_dual_min_distance [Fintype G] (hq3 : 3 ≤ Fintype.card G)
    (w : G × G → ZMod 2)
    (hw : w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2))) (hne : w ≠ 0) :
    (Fintype.card G : ℤ) ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  classical
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  rcases rc_dual_core hq3 x.1 x.2 with hz | ⟨h1, _⟩
  · exfalso
    apply hne
    funext p
    exact hz p.1 p.2
  · exact h1

omit [AddCommGroup G] in
/-- **Theorem 3.2: the words of weight `q` of `C_RC^⊥` are the rows and the
columns** (`q ≥ 3`). -/
theorem rc_dual_weight_q [Fintype G] [DecidableEq G] (hq3 : 3 ≤ Fintype.card G)
    (w : G × G → ZMod 2)
    (hw : w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)))
    (hq : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (Fintype.card G : ℤ)) :
    ∃ t, (∀ u v, w (u, v) = if u = t then 1 else 0) ∨
      (∀ u v, w (u, v) = if v = t then 1 else 0) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  have hq' : ∑ u, ∑ v, bit2 (x.1 u + x.2 v) = (Fintype.card G : ℤ) := hq
  rcases rc_dual_core hq3 x.1 x.2 with hz | ⟨_, h2⟩
  · exfalso
    have h0 : ∑ u, ∑ v, bit2 (x.1 u + x.2 v) = 0 :=
      Finset.sum_eq_zero (fun u _ => Finset.sum_eq_zero (fun v _ => by
        rw [hz u v]
        decide))
    have h3 : (3 : ℤ) ≤ (Fintype.card G : ℤ) := by exact_mod_cast hq3
    linarith
  · obtain ⟨t, ht⟩ := h2 hq'
    exact ⟨t, ht⟩

/-! ## The dimension of `C_L` itself: `dim C_L = q² - dim C_L^⊥`

Let `M` be the `q² × 3q` incidence matrix of the lines of the net of `L`
(`lineMatrix`).  Then

* `range M.mulVecLin = range (wordMap F L)`, the code spanned by the lines
  (`lineMatrix_range`);
* `ker Mᵀ.mulVecLin` is the set of vectors satisfying the row, column and
  symbol checks, i.e. `C_L` (`mem_ker_lineMatrix_iff`).

Since a matrix and its transpose have the same rank (`Matrix.rank_transpose`),
rank-nullity gives `dim C_L + dim C_L^⊥ = q²` (`code_finrank`).  For the dyadic
table this is `dim C_RCD(m) = q² - 3q + m + 2` (Theorem 3.6), written without
subtraction in `rcd_code_finrank`. -/

/-- Rank-nullity with `rank Mᵀ = rank M`:
`dim ker Mᵀ + dim range M = (number of rows of M)`. -/
theorem rank_nullity_transpose {ι κ F : Type*} [Field F] [Fintype ι] [Fintype κ]
    (M : Matrix ι κ F) :
    Module.finrank F (LinearMap.ker M.transpose.mulVecLin)
      + Module.finrank F (LinearMap.range M.mulVecLin) = Fintype.card ι := by
  have h := LinearMap.finrank_range_add_finrank_ker M.transpose.mulVecLin
  have e : Module.finrank F (LinearMap.range M.transpose.mulVecLin)
      = Module.finrank F (LinearMap.range M.mulVecLin) := Matrix.rank_transpose M
  rw [e, Module.finrank_fintype_fun_eq_card] at h
  omega

omit [AddCommGroup G] in
/-- The incidence matrix of the `3q` lines of the net of `L`: rows are the cells
`p = (u, v)`, columns are the rows `R_u`, the columns `C_v` and the symbol
classes `T_t`. -/
def lineMatrix (F : Type*) [Field F] [DecidableEq G] (L : G → G → G) :
    Matrix (G × G) (G ⊕ (G ⊕ G)) F :=
  fun p => Sum.elim (fun u => if p.1 = u then 1 else 0)
    (Sum.elim (fun v => if p.2 = v then 1 else 0)
      (fun t => if L p.1 p.2 = t then 1 else 0))

omit [AddCommGroup G] in
/-- `M y` is the word `A(u) + B(v) + C(L(u,v))` with `(A, B, C) = y`. -/
theorem lineMatrix_mulVec [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (y : G ⊕ (G ⊕ G) → F) (p : G × G) :
    (lineMatrix F L).mulVecLin y p
      = y (Sum.inl p.1)
        + (y (Sum.inr (Sum.inl p.2)) + y (Sum.inr (Sum.inr (L p.1 p.2)))) := by
  change ∑ k, lineMatrix F L p k * y k = _
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type]
  simp [lineMatrix]

omit [AddCommGroup G] in
/-- The column space of the incidence matrix is `range wordMap`. -/
theorem lineMatrix_range [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) :
    LinearMap.range (lineMatrix F L).mulVecLin = LinearMap.range (wordMap F L) := by
  apply le_antisymm
  · rintro _ ⟨y, rfl⟩
    refine ⟨(fun u => y (Sum.inl u), fun v => y (Sum.inr (Sum.inl v)),
      fun t => y (Sum.inr (Sum.inr t))), ?_⟩
    funext p
    refine Eq.trans ?_ (lineMatrix_mulVec L y p).symm
    exact add_assoc (y (Sum.inl p.1)) (y (Sum.inr (Sum.inl p.2)))
      (y (Sum.inr (Sum.inr (L p.1 p.2))))
  · rintro _ ⟨x, rfl⟩
    refine ⟨Sum.elim x.1 (Sum.elim x.2.1 x.2.2), ?_⟩
    funext p
    refine (lineMatrix_mulVec L _ p).trans ?_
    exact (add_assoc (x.1 p.1) (x.2.1 p.2) (x.2.2 (L p.1 p.2))).symm

omit [AddCommGroup G] in
/-- The row check as a sum over all cells. -/
theorem row_check_sum [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (x : G × G → F) (u : G) :
    ∑ p : G × G, (if p.1 = u then (1 : F) else 0) * x p = ∑ v, x (u, v) := by
  rw [Fintype.sum_prod_type, Finset.sum_eq_single u]
  · simp
  · intro a _ ha
    simp [ha]
  · intro h
    exact absurd (Finset.mem_univ u) h

omit [AddCommGroup G] in
/-- The column check as a sum over all cells. -/
theorem col_check_sum [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (x : G × G → F) (v : G) :
    ∑ p : G × G, (if p.2 = v then (1 : F) else 0) * x p = ∑ u, x (u, v) := by
  rw [Fintype.sum_prod_type]
  exact Finset.sum_congr rfl (fun a _ => by simp)

omit [AddCommGroup G] in
/-- The symbol check as a sum over all cells. -/
theorem sym_check_sum [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (x : G × G → F) (t : G) :
    ∑ p : G × G, (if L p.1 p.2 = t then (1 : F) else 0) * x p
      = ∑ u, ∑ v, (if L u v = t then x (u, v) else 0) := by
  rw [Fintype.sum_prod_type]
  refine Finset.sum_congr rfl (fun a _ => Finset.sum_congr rfl (fun b _ => ?_))
  by_cases c : L a b = t
  · simp [c]
  · simp [c]

omit [AddCommGroup G] in
/-- `ker Mᵀ` is `C_L`: the vectors satisfying the row, column and symbol
checks. -/
theorem mem_ker_lineMatrix_iff [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (x : G × G → F) :
    x ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin
      ↔ ((∀ u, ∑ v, x (u, v) = 0) ∧ (∀ v, ∑ u, x (u, v) = 0) ∧
          (∀ t, ∑ u, ∑ v, (if L u v = t then x (u, v) else 0) = 0)) := by
  rw [LinearMap.mem_ker]
  constructor
  · intro hx
    refine ⟨fun u => ?_, fun v => ?_, fun t => ?_⟩
    · rw [← row_check_sum x u]
      exact congrFun hx (Sum.inl u)
    · rw [← col_check_sum x v]
      exact congrFun hx (Sum.inr (Sum.inl v))
    · rw [← sym_check_sum L x t]
      exact congrFun hx (Sum.inr (Sum.inr t))
  · rintro ⟨hr, hc, hs⟩
    funext k
    rcases k with u | v | t
    · exact (row_check_sum x u).trans (hr u)
    · exact (col_check_sum x v).trans (hc v)
    · exact (sym_check_sum L x t).trans (hs t)

omit [AddCommGroup G] in
/-- **`dim C_L + dim C_L^⊥ = q²`** for every Latin square `L` and every field. -/
theorem code_finrank [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) :
    Module.finrank F (LinearMap.ker (lineMatrix F L).transpose.mulVecLin)
      + Module.finrank F (LinearMap.range (wordMap F L))
      = Fintype.card G * Fintype.card G := by
  have h := rank_nullity_transpose (lineMatrix F L)
  rw [lineMatrix_range L, Fintype.card_prod] at h
  exact h

/-- **Theorem 3.6: `dim C_RCD(m) = q² - 3q + m + 2`**, written as
`dim C_RCD(m) + 3q = q² + m + 2` with `q = 2^m`. -/
theorem rcd_code_finrank (m : ℕ) :
    Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2)
          (fun u v : Fin m → ZMod 2 => u + v)).transpose.mulVecLin)
      + 3 * Fintype.card (Fin m → ZMod 2)
      = Fintype.card (Fin m → ZMod 2) * Fintype.card (Fin m → ZMod 2) + (m + 2) := by
  have a := code_finrank (F := ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)
  have b := rcd_range_finrank m
  linarith

/-! ## Theorem 3.2: `dim C_RC = (q - 1)²`

The same argument for the `q² × 2q` incidence matrix of the rows and columns
(`rcLineMatrix`): its column space is `range rcWordMap = C_RC^⊥`, the kernel of
its transpose is `C_RC` (the vectors with all row sums and all column sums
zero), so `dim C_RC + dim C_RC^⊥ = q²`.  With `dim C_RC^⊥ = 2q - 1`
(`rc_range_finrank`) this gives `dim C_RC = q² - 2q + 1 = (q - 1)²`, written
without subtraction in `rc_code_finrank`. -/

omit [AddCommGroup G] in
/-- The incidence matrix of the `2q` rows and columns. -/
def rcLineMatrix (F : Type*) [Field F] [DecidableEq G] :
    Matrix (G × G) (G ⊕ G) F :=
  fun p => Sum.elim (fun u => if p.1 = u then 1 else 0)
    (fun v => if p.2 = v then 1 else 0)

omit [AddCommGroup G] in
/-- `M y` is the word `A(u) + B(v)` with `(A, B) = y`. -/
theorem rcLineMatrix_mulVec [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (y : G ⊕ G → F) (p : G × G) :
    (rcLineMatrix (G := G) F).mulVecLin y p
      = y (Sum.inl p.1) + y (Sum.inr p.2) := by
  change ∑ k, rcLineMatrix (G := G) F p k * y k = _
  rw [Fintype.sum_sum_type]
  simp [rcLineMatrix]

omit [AddCommGroup G] in
/-- The column space of the incidence matrix is `range rcWordMap`. -/
theorem rcLineMatrix_range [Fintype G] [DecidableEq G] {F : Type*} [Field F] :
    LinearMap.range (rcLineMatrix (G := G) F).mulVecLin
      = LinearMap.range (rcWordMap (G := G) F) := by
  apply le_antisymm
  · rintro _ ⟨y, rfl⟩
    refine ⟨(fun u => y (Sum.inl u), fun v => y (Sum.inr v)), ?_⟩
    funext p
    exact (rcLineMatrix_mulVec y p).symm
  · rintro _ ⟨x, rfl⟩
    refine ⟨Sum.elim x.1 x.2, ?_⟩
    funext p
    exact rcLineMatrix_mulVec (Sum.elim x.1 x.2) p

omit [AddCommGroup G] in
/-- `ker Mᵀ` is `C_RC`: the vectors with all row sums and all column sums zero. -/
theorem mem_ker_rcLineMatrix_iff [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (x : G × G → F) :
    x ∈ LinearMap.ker (rcLineMatrix (G := G) F).transpose.mulVecLin
      ↔ ((∀ u, ∑ v, x (u, v) = 0) ∧ (∀ v, ∑ u, x (u, v) = 0)) := by
  rw [LinearMap.mem_ker]
  constructor
  · intro hx
    refine ⟨fun u => ?_, fun v => ?_⟩
    · rw [← row_check_sum x u]
      exact congrFun hx (Sum.inl u)
    · rw [← col_check_sum x v]
      exact congrFun hx (Sum.inr v)
  · rintro ⟨hr, hc⟩
    funext k
    rcases k with u | v
    · exact (row_check_sum x u).trans (hr u)
    · exact (col_check_sum x v).trans (hc v)

omit [AddCommGroup G] in
/-- **`dim C_RC + dim C_RC^⊥ = q²`.** -/
theorem rc_code_finrank_add [Fintype G] [DecidableEq G] {F : Type*} [Field F] :
    Module.finrank F (LinearMap.ker (rcLineMatrix (G := G) F).transpose.mulVecLin)
      + Module.finrank F (LinearMap.range (rcWordMap (G := G) F))
      = Fintype.card G * Fintype.card G := by
  have h := rank_nullity_transpose (rcLineMatrix (G := G) F)
  rw [rcLineMatrix_range, Fintype.card_prod] at h
  exact h

omit [AddCommGroup G] in
/-- **Theorem 3.2: `dim C_RC = (q - 1)²`**, written as
`dim C_RC + 2q = q² + 1`. -/
theorem rc_code_finrank [Fintype G] [DecidableEq G] {F : Type*} [Field F] (u0 : G) :
    Module.finrank F (LinearMap.ker (rcLineMatrix (G := G) F).transpose.mulVecLin)
      + 2 * Fintype.card G
      = Fintype.card G * Fintype.card G + 1 := by
  have a := rc_code_finrank_add (G := G) (F := F)
  have b := rc_range_finrank (F := F) u0
  linarith

/-! ## The lines and the sums of two parallel lines, as words of the subspaces

The converse statements, for any Latin square `L` over `F_2`:

* a row, a column and a symbol class are words of `C_L^⊥ = range wordMap`
  (by `LinearMap.mem_range_self`) of weight `q` (`row_word_weight`,
  `col_word_weight`, `sym_word_weight`);
* the sum of two columns and the sum of two symbol classes lie in the hull
  (`two_cols_mem_hull`, `two_syms_mem_hull`) and have weight `2q`
  (`two_cols_weight`, `two_syms_weight`); the case of two rows is
  `two_rows_mem_hull`, `two_rows_weight'`.

So the bounds `d(C_L^⊥) ≥ q` (for the dyadic table) and `d(Hull) ≥ 2q` are
attained by all the words listed in Theorems 4.24 and 4.31. -/

/-- `[δ ≠ 0] = δ` for an indicator `δ ∈ {0, 1} ⊆ F_2`. -/
theorem bit_ind (P : Prop) [Decidable P] :
    (if (if P then (1 : ZMod 2) else 0) = 0 then (0 : ℤ) else 1)
      = if P then 1 else 0 := by
  by_cases c : P
  · simp [c]
  · simp [c]

/-- The same for the sum of two indicators of disjoint conditions. -/
theorem bit_ind_two (P Q : Prop) [Decidable P] [Decidable Q] (h : ¬ (P ∧ Q)) :
    (if (if P then (1 : ZMod 2) else 0) + (if Q then 1 else 0) = 0
        then (0 : ℤ) else 1)
      = (if P then 1 else 0) + (if Q then 1 else 0) := by
  by_cases c1 : P
  · have c2 : ¬ Q := fun c2 => h ⟨c1, c2⟩
    simp [c1, c2]
  · by_cases c2 : Q
    · simp [c1, c2]
    · simp [c1, c2]

omit [AddCommGroup G] in
/-- A row has `q` cells. -/
theorem row_int_sum [Fintype G] [DecidableEq G] (u0 : G) :
    ∑ u : G, ∑ _v : G, (if u = u0 then (1 : ℤ) else 0) = (Fintype.card G : ℤ) := by
  have e : ∀ u : G, ∑ _v : G, (if u = u0 then (1 : ℤ) else 0)
      = (Fintype.card G : ℤ) * (if u = u0 then (1 : ℤ) else 0) := by
    intro u
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have s1 : ∑ u : G, (if u = u0 then (1 : ℤ) else 0) = 1 := by simp
  rw [Finset.sum_congr rfl (fun u _ => e u), ← Finset.mul_sum, s1, mul_one]

omit [AddCommGroup G] in
/-- A column has `q` cells. -/
theorem col_int_sum [Fintype G] [DecidableEq G] (v0 : G) :
    ∑ _u : G, ∑ v : G, (if v = v0 then (1 : ℤ) else 0) = (Fintype.card G : ℤ) := by
  have e : ∀ _u : G, ∑ v : G, (if v = v0 then (1 : ℤ) else 0) = 1 := by
    intro _
    simp
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

omit [AddCommGroup G] in
/-- A symbol class has `q` cells. -/
theorem sym_int_sum [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (t0 : G) :
    ∑ u : G, ∑ v : G, (if L u v = t0 then (1 : ℤ) else 0) = (Fintype.card G : ℤ) := by
  have e : ∀ u : G, ∑ v : G, (if L u v = t0 then (1 : ℤ) else 0) = 1 := by
    intro u
    have e1 : ∑ v : G, (if L u v = t0 then (1 : ℤ) else 0)
        = ∑ t : G, (if t = t0 then (1 : ℤ) else 0) :=
      (hrow u).sum_comp (fun t => if t = t0 then (1 : ℤ) else 0)
    rw [e1]
    simp
  rw [Finset.sum_congr rfl (fun u _ => e u)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]

omit [AddCommGroup G] in
/-- A row is a word of weight `q` of `C_L^⊥`. -/
theorem row_word_weight [Fintype G] [DecidableEq G] (L : G → G → G) (u0 : G) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun u => if u = u0 then 1 else 0, fun _ => 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ) := by
  have hval : ∀ u v, wordMap (ZMod 2) L
        ((fun u => if u = u0 then 1 else 0, fun _ => 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v)
      = (if u = u0 then 1 else 0) := by
    intro u v
    change (if u = u0 then (1 : ZMod 2) else 0) + 0 + 0 = _
    rw [add_zero, add_zero]
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun u => if u = u0 then 1 else 0, fun _ => 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u : G, ∑ v : G, (if u = u0 then (1 : ℤ) else 0) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hval u v]
      exact bit_ind _))
  rw [e]
  exact row_int_sum u0

omit [AddCommGroup G] in
/-- A column is a word of weight `q` of `C_L^⊥`. -/
theorem col_word_weight [Fintype G] [DecidableEq G] (L : G → G → G) (v0 : G) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun v => if v = v0 then 1 else 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ) := by
  have hval : ∀ u v, wordMap (ZMod 2) L
        ((fun _ => 0, fun v => if v = v0 then 1 else 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v)
      = (if v = v0 then 1 else 0) := by
    intro u v
    change (0 : ZMod 2) + (if v = v0 then 1 else 0) + 0 = _
    rw [zero_add, add_zero]
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun v => if v = v0 then 1 else 0, fun _ => 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u : G, ∑ v : G, (if v = v0 then (1 : ℤ) else 0) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hval u v]
      exact bit_ind _))
  rw [e]
  exact col_int_sum v0

omit [AddCommGroup G] in
/-- A symbol class is a word of weight `q` of `C_L^⊥`. -/
theorem sym_word_weight [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (t0 : G) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0, fun t => if t = t0 then 1 else 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ) := by
  have hval : ∀ u v, wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0, fun t => if t = t0 then 1 else 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v)
      = (if L u v = t0 then 1 else 0) := by
    intro u v
    change (0 : ZMod 2) + 0 + (if L u v = t0 then 1 else 0) = _
    rw [add_zero, zero_add]
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0, fun t => if t = t0 then 1 else 0) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u : G, ∑ v : G, (if L u v = t0 then (1 : ℤ) else 0) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hval u v]
      exact bit_ind _))
  rw [e]
  exact sym_int_sum L hrow t0

omit [AddCommGroup G] in
/-- The sum of two distinct columns has weight `2q`. -/
theorem two_cols_weight [Fintype G] [DecidableEq G] (L : G → G → G) (v1 v2 : G)
    (hne : v1 ≠ v2) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun v => (if v = v1 then 1 else 0) + (if v = v2 then 1 else 0),
          fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = 2 * (Fintype.card G : ℤ) := by
  have hval : ∀ u v, wordMap (ZMod 2) L
        ((fun _ => 0, fun v => (if v = v1 then 1 else 0) + (if v = v2 then 1 else 0),
          fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v)
      = (if v = v1 then 1 else 0) + (if v = v2 then 1 else 0) := by
    intro u v
    change (0 : ZMod 2) + ((if v = v1 then 1 else 0) + (if v = v2 then 1 else 0)) + 0 = _
    rw [zero_add, add_zero]
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun v => (if v = v1 then 1 else 0) + (if v = v2 then 1 else 0),
          fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u : G, ∑ v : G, ((if v = v1 then (1 : ℤ) else 0) + (if v = v2 then 1 else 0)) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hval u v]
      exact bit_ind_two _ _ (fun h => hne (h.1.symm.trans h.2))))
  rw [e]
  simp only [Finset.sum_add_distrib]
  rw [col_int_sum v1, col_int_sum v2]
  ring

omit [AddCommGroup G] in
/-- The sum of two distinct symbol classes has weight `2q`. -/
theorem two_syms_weight [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (t1 t2 : G) (hne : t1 ≠ t2) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0,
          fun t => (if t = t1 then 1 else 0) + (if t = t2 then 1 else 0)) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = 2 * (Fintype.card G : ℤ) := by
  have hval : ∀ u v, wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0,
          fun t => (if t = t1 then 1 else 0) + (if t = t2 then 1 else 0)) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v)
      = (if L u v = t1 then 1 else 0) + (if L u v = t2 then 1 else 0) := by
    intro u v
    change (0 : ZMod 2) + 0 + ((if L u v = t1 then 1 else 0) + (if L u v = t2 then 1 else 0)) = _
    rw [add_zero, zero_add]
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0,
          fun t => (if t = t1 then 1 else 0) + (if t = t2 then 1 else 0)) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u : G, ∑ v : G, ((if L u v = t1 then (1 : ℤ) else 0) + (if L u v = t2 then 1 else 0)) :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => by
      rw [hval u v]
      exact bit_ind_two _ _ (fun h => hne (h.1.symm.trans h.2))))
  rw [e]
  simp only [Finset.sum_add_distrib]
  rw [sym_int_sum L hrow t1, sym_int_sum L hrow t2]
  ring

omit [AddCommGroup G] in
/-- The sum of two columns is a word of the hull (`b = 2`, `a = c = 0`). -/
theorem two_cols_mem_hull [Fintype G] [DecidableEq G] (L : G → G → G) (v1 v2 : G) :
    wordMap (ZMod 2) L
        ((fun _ => 0, fun v => (if v = v1 then 1 else 0) + (if v = v2 then 1 else 0),
          fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
      ∈ (LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L) := by
  refine Submodule.mem_map.mpr ⟨_, ?_, rfl⟩
  rw [LinearMap.mem_ker]
  have s1 : ∑ v, (if v = v1 then (1 : ZMod 2) else 0) = 1 := by simp
  have s2 : ∑ v, (if v = v2 then (1 : ZMod 2) else 0) = 1 := by simp
  refine Prod.ext ?_ ?_
  · change ∑ _u : G, (0 : ZMod 2)
      + ∑ v, ((if v = v1 then (1 : ZMod 2) else 0) + (if v = v2 then 1 else 0)) = 0
    rw [Finset.sum_add_distrib, s1, s2, Finset.sum_const_zero]
    decide
  · change ∑ v, ((if v = v1 then (1 : ZMod 2) else 0) + (if v = v2 then 1 else 0))
      + ∑ _t : G, (0 : ZMod 2) = 0
    rw [Finset.sum_add_distrib, s1, s2, Finset.sum_const_zero]
    decide

omit [AddCommGroup G] in
/-- The sum of two symbol classes is a word of the hull (`c = 2`, `a = b = 0`). -/
theorem two_syms_mem_hull [Fintype G] [DecidableEq G] (L : G → G → G) (t1 t2 : G) :
    wordMap (ZMod 2) L
        ((fun _ => 0, fun _ => 0,
          fun t => (if t = t1 then 1 else 0) + (if t = t2 then 1 else 0)) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
      ∈ (LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L) := by
  refine Submodule.mem_map.mpr ⟨_, ?_, rfl⟩
  rw [LinearMap.mem_ker]
  have s1 : ∑ t, (if t = t1 then (1 : ZMod 2) else 0) = 1 := by simp
  have s2 : ∑ t, (if t = t2 then (1 : ZMod 2) else 0) = 1 := by simp
  refine Prod.ext ?_ ?_
  · change ∑ _u : G, (0 : ZMod 2) + ∑ _v : G, (0 : ZMod 2) = 0
    rw [Finset.sum_const_zero, add_zero]
  · change ∑ _v : G, (0 : ZMod 2)
      + ∑ t, ((if t = t1 then (1 : ZMod 2) else 0) + (if t = t2 then 1 else 0)) = 0
    rw [Finset.sum_add_distrib, s1, s2, Finset.sum_const_zero]
    decide

/-! ## Theorem 4.15 for the subspace `C_L`

`C_L = ker Mᵀ` over `F_2` (`mem_ker_lineMatrix_iff`).  The statements of
Theorem 4.15, proved earlier for functions satisfying the checks, are
transferred to this subspace:

* every nonzero word of `C_L` has weight at least `4` (`code_min_distance`);
* if a word of `C_L` of weight at most `4` is nonzero at the cell `(u, v)`,
  then there are `u' ≠ u`, `v' ≠ v` forming an intercalate with it:
  `L(u,v) = L(u',v')` and `L(u,v') = L(u',v)` (`code_weight_four`);
* conversely the indicator of the four cells of an intercalate is a word of
  `C_L` (`intercalate_mem_code`). -/

omit [AddCommGroup G] in
/-- **Theorem 4.15: `d(C_L) ≥ 4`.** -/
theorem code_min_distance [Fintype G] [DecidableEq G] (L : G → G → G)
    (x : G × G → ZMod 2)
    (hx : x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin) (hne : x ≠ 0) :
    4 ≤ ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) := by
  obtain ⟨hr, hc, _⟩ := (mem_ker_lineMatrix_iff L x).mp hx
  obtain ⟨p, hp⟩ := Function.ne_iff.mp hne
  have hp' : (fun u v => x (u, v)) p.1 p.2 ≠ 0 := hp
  have h : 4 ≤ (Finset.univ.filter (fun q : G × G => x q ≠ 0)).card :=
    codeword_weight_ge_four (fun u v => x (u, v)) hr hc p.1 p.2 hp'
  rw [weight_eq_card x]
  exact_mod_cast h

omit [AddCommGroup G] in
/-- **Theorem 4.15: a word of weight `4` of `C_L` is an intercalate.** -/
theorem code_weight_four [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (x : G × G → ZMod 2)
    (hx : x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
    (u v : G) (huv : x (u, v) ≠ 0)
    (hW : ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) ≤ 4) :
    ∃ u' v', u' ≠ u ∧ v' ≠ v ∧ L u v = L u' v' ∧ L u v' = L u' v := by
  have hchk := (mem_ker_lineMatrix_iff L x).mp hx
  have horth := (code_iff_orth_lines L x).mp hchk
  obtain ⟨hr, hc, _⟩ := hchk
  have hsym : ∀ C : G → ZMod 2, ∑ p : G × G, x (p.1, p.2) * C (L p.1 p.2) = 0 := by
    intro C
    have h := horth (wordMap (ZMod 2) L (fun _ => 0, fun _ => 0, C))
      (LinearMap.mem_range_self _ _)
    have h' : ∑ u, ∑ v, x (u, v) * (0 + 0 + C (L u v)) = 0 := h
    rw [Fintype.sum_prod_type]
    refine Eq.trans ?_ h'
    exact Finset.sum_congr rfl (fun a _ => Finset.sum_congr rfl (fun b _ => by simp))
  have hcard : (Finset.univ.filter (fun q : G × G => x q ≠ 0)).card ≤ 4 := by
    rw [weight_eq_card x] at hW
    exact_mod_cast hW
  exact weight_four_intercalate L (fun u v v' h => (hrow u).1 h)
    (fun v u u' h => (hcol v).1 h) (fun u v => x (u, v)) hr hc hsym u v huv hcard

omit [AddCommGroup G] in
/-- The indicator function of the four cells `{u, u'} × {v, v'}`. -/
def intercalateWord [DecidableEq G] (u u' v v' : G) : G × G → ZMod 2 :=
  fun p => ((if p.1 = u then 1 else 0) + (if p.1 = u' then 1 else 0))
    * ((if p.2 = v then 1 else 0) + (if p.2 = v' then 1 else 0))

omit [AddCommGroup G] in
/-- **Theorem 4.15 (converse): an intercalate is a word of `C_L`.** -/
theorem intercalate_mem_code [Fintype G] [DecidableEq G] (L : G → G → G)
    (u u' v v' : G) (e1 : L u v = L u' v') (e2 : L u v' = L u' v) :
    intercalateWord u u' v v' ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin := by
  obtain ⟨hr, hc, hs⟩ := intercalate_codeword L u u' v v' e1 e2
    (fun r c => intercalateWord u u' v v' (r, c)) (fun _ _ => rfl)
  refine (mem_ker_lineMatrix_iff L (intercalateWord u u' v v')).mpr
    ⟨hr, hc, fun t => ?_⟩
  rw [← sym_check_sum L (intercalateWord u u' v v') t]
  have h := hs (fun s => if s = t then 1 else 0)
  refine Eq.trans ?_ h
  exact Finset.sum_congr rfl (fun p _ => mul_comm _ _)

/-! ## Theorem 4.15, completed for the subspace `C_L`: the words of weight `4`

* `rectangle_intercalate`: a word of `C_L` supported on the four cells of a
  rectangle (and of weight at most `4`) forces the rectangle to be an
  intercalate (the second half of `weight_four_intercalate`, for a given
  rectangle).
* `rectangle_word_eq`: a word of weight at most `4` which is nonzero on the four
  cells of a rectangle is the indicator function `intercalateWord` of these
  cells.
* `intercalateWord_weight`: this indicator function has weight `4`.
* `code_weight_four_eq`: a word of `C_L` of weight at most `4`, nonzero at
  `(u, v)`, is `intercalateWord u u' v v'` for an intercalate `u, u', v, v'`.

With `code_min_distance` and `intercalate_mem_code`: `d(C_L) ≥ 4`, and the words
of weight `4` of `C_L` are exactly the indicator functions of the
intercalates of `L`. -/

omit [AddCommGroup G] in
/-- **Theorem 4.15 (a rectangle supporting a codeword is an intercalate).** -/
theorem rectangle_intercalate [Fintype G] (L : G → G → G)
    (hrowL : ∀ u v v', L u v = L u v' → v = v')
    (hcolL : ∀ v u u', L u v = L u' v → u = u')
    (x : G → G → ZMod 2)
    (hsym : ∀ C : G → ZMod 2, ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2) = 0)
    (u v u' v' : G) (hu' : u' ≠ u) (hv' : v' ≠ v) (huv : x u v ≠ 0)
    (h2' : x u v' ≠ 0) (h3' : x u' v ≠ 0) (h4' : x u' v' ≠ 0)
    (hcard : (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0)).card ≤ 4) :
    L u v = L u' v' ∧ L u v' = L u' v := by
  classical
  have one : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
  have m : ∀ r c : G, x r c ≠ 0 →
      (r, c) ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0) :=
    fun r c h => Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩
  have key : ∀ C : G → ZMod 2,
      C (L u v) + C (L u v') + C (L u' v) + C (L u' v') = 0 := by
    intro C
    have hs := hsym C
    have hfil : ∑ p ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0),
          x p.1 p.2 * C (L p.1 p.2)
        = ∑ p : G × G, x p.1 p.2 * C (L p.1 p.2) :=
      Finset.sum_filter_of_ne (fun p _ hp => left_ne_zero_of_mul hp)
    have h4 : ∑ p ∈ Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0),
          x p.1 p.2 * C (L p.1 p.2)
        = x u v * C (L u v) + x u v' * C (L u v') + x u' v * C (L u' v)
          + x u' v' * C (L u' v') :=
      sum_four (Finset.univ.filter (fun p : G × G => x p.1 p.2 ≠ 0))
        (u, v) (u, v') (u', v) (u', v')
        (pair_ne_of_snd u u (Ne.symm hv'))
        (pair_ne_of_fst v v (Ne.symm hu'))
        (pair_ne_of_fst v v' (Ne.symm hu'))
        (pair_ne_of_fst v' v (Ne.symm hu'))
        (pair_ne_of_fst v' v' (Ne.symm hu'))
        (pair_ne_of_snd u' u' (Ne.symm hv'))
        (m u v huv) (m u v' h2') (m u' v h3') (m u' v' h4') hcard
        (fun p : G × G => x p.1 p.2 * C (L p.1 p.2))
    rw [hfil, hs] at h4
    rw [one _ huv, one _ h2', one _ h3', one _ h4', one_mul, one_mul, one_mul,
      one_mul] at h4
    exact h4.symm
  have h12 : L u v ≠ L u v' := fun e => hv' (hrowL u v v' e).symm
  have h13 : L u v ≠ L u' v := fun e => hu' (hcolL v u u' e).symm
  exact rectangle_pairs_off (L u v) (L u v') (L u' v) (L u' v') h12 h13 key

/-- A set with at most four elements containing four distinct elements consists
of these elements. -/
theorem support_four {α : Type*} (s : Finset α) (a b c d : α)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c) (hbd : b ≠ d)
    (hcd : c ≠ d) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) (hd : d ∈ s)
    (hcard : s.card ≤ 4) :
    ∀ y ∈ s, y = a ∨ y = b ∨ y = c ∨ y = d := by
  classical
  have hsub : ({a, b, c, d} : Finset α) ⊆ s := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with h | h | h | h <;> rw [h] <;> assumption
  have n1 : a ∉ ({b, c, d} : Finset α) := by simp [hab, hac, had]
  have n2 : b ∉ ({c, d} : Finset α) := by simp [hbc, hbd]
  have hcard4 : ({a, b, c, d} : Finset α).card = 2 + 1 + 1 := by
    rw [Finset.card_insert_of_notMem n1, Finset.card_insert_of_notMem n2,
      Finset.card_pair hcd]
  have heq : ({a, b, c, d} : Finset α) = s :=
    Finset.eq_of_subset_of_card_le hsub (by
      rw [hcard4]
      omega)
  intro y hy
  rw [← heq] at hy
  simpa only [Finset.mem_insert, Finset.mem_singleton] using hy

omit [AddCommGroup G] in
/-- `1_u + 1_{u'} = 1_{{u, u'}}` for `u ≠ u'`. -/
theorem pair_ind {R : Type*} [Semiring R] [DecidableEq G] (r u u' : G) (h : u' ≠ u) :
    (if r = u then (1 : R) else 0) + (if r = u' then 1 else 0)
      = if r = u ∨ r = u' then 1 else 0 := by
  by_cases c1 : r = u
  · have c2 : ¬ (r = u') := fun c2 => h (c2.symm.trans c1)
    have a1 : (if r = u then (1 : R) else 0) = 1 := by simp [c1]
    have a2 : (if r = u' then (1 : R) else 0) = 0 := by simp [c2]
    have a3 : (if r = u ∨ r = u' then (1 : R) else 0) = 1 := by simp [c1]
    rw [a1, a2, a3, add_zero]
  · have a1 : (if r = u then (1 : R) else 0) = 0 := by simp [c1]
    by_cases c2 : r = u'
    · have a2 : (if r = u' then (1 : R) else 0) = 1 := by simp [c2]
      have a3 : (if r = u ∨ r = u' then (1 : R) else 0) = 1 := by simp [c2]
      rw [a1, a2, a3, zero_add]
    · have a2 : (if r = u' then (1 : R) else 0) = 0 := by simp [c2]
      have a3 : (if r = u ∨ r = u' then (1 : R) else 0) = 0 := by simp [c1, c2]
      rw [a1, a2, a3, add_zero]

/-- `[δ δ' ≠ 0] = δ δ'` for two indicators. -/
theorem bit_ind_mul (P Q : Prop) [Decidable P] [Decidable Q] :
    (if (if P then (1 : ZMod 2) else 0) * (if Q then 1 else 0) = 0
        then (0 : ℤ) else 1)
      = (if P then 1 else 0) * (if Q then 1 else 0) := by
  by_cases c1 : P
  · by_cases c2 : Q
    · simp [c1, c2]
    · simp [c1, c2]
  · by_cases c2 : Q
    · simp [c1, c2]
    · simp [c1, c2]

omit [AddCommGroup G] in
/-- A word of weight at most `4` which is nonzero on the four cells of a
rectangle is the indicator function of these cells. -/
theorem rectangle_word_eq [Fintype G] [DecidableEq G] (x : G × G → ZMod 2)
    (u u' v v' : G) (hu' : u' ≠ u) (hv' : v' ≠ v) (h1 : x (u, v) ≠ 0)
    (h2 : x (u, v') ≠ 0) (h3 : x (u', v) ≠ 0) (h4 : x (u', v') ≠ 0)
    (hcard : (Finset.univ.filter (fun q : G × G => x q ≠ 0)).card ≤ 4) :
    x = intercalateWord u u' v v' := by
  have one : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
  have m : ∀ q : G × G, x q ≠ 0 →
      q ∈ Finset.univ.filter (fun q : G × G => x q ≠ 0) :=
    fun q h => Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩
  have hsupp := support_four (Finset.univ.filter (fun q : G × G => x q ≠ 0))
    (u, v) (u, v') (u', v) (u', v')
    (pair_ne_of_snd u u (Ne.symm hv'))
    (pair_ne_of_fst v v (Ne.symm hu'))
    (pair_ne_of_fst v v' (Ne.symm hu'))
    (pair_ne_of_fst v' v (Ne.symm hu'))
    (pair_ne_of_fst v' v' (Ne.symm hu'))
    (pair_ne_of_snd u' u' (Ne.symm hv'))
    (m _ h1) (m _ h2) (m _ h3) (m _ h4) hcard
  have eiw : ∀ q : G × G, intercalateWord u u' v v' q
      = (if q.1 = u ∨ q.1 = u' then 1 else 0)
        * (if q.2 = v ∨ q.2 = v' then 1 else 0) := by
    intro q
    change ((if q.1 = u then (1 : ZMod 2) else 0) + (if q.1 = u' then 1 else 0))
      * ((if q.2 = v then 1 else 0) + (if q.2 = v' then 1 else 0)) = _
    rw [pair_ind q.1 u u' hu', pair_ind q.2 v v' hv']
  funext q
  rw [eiw q]
  by_cases hq : x q = 0
  · rw [hq]
    by_cases ca : q.1 = u ∨ q.1 = u'
    · by_cases cb : q.2 = v ∨ q.2 = v'
      · exfalso
        rcases ca with a | a
        · rcases cb with b | b
          · have e : q = (u, v) := Prod.ext a b
            rw [e] at hq
            exact h1 hq
          · have e : q = (u, v') := Prod.ext a b
            rw [e] at hq
            exact h2 hq
        · rcases cb with b | b
          · have e : q = (u', v) := Prod.ext a b
            rw [e] at hq
            exact h3 hq
          · have e : q = (u', v') := Prod.ext a b
            rw [e] at hq
            exact h4 hq
      · have e : (if q.2 = v ∨ q.2 = v' then (1 : ZMod 2) else 0) = 0 := by simp [cb]
        rw [e, mul_zero]
    · have e : (if q.1 = u ∨ q.1 = u' then (1 : ZMod 2) else 0) = 0 := by simp [ca]
      rw [e, zero_mul]
  · have hx1 := one _ hq
    rcases hsupp q (m q hq) with h | h | h | h
    · rw [hx1, h]
      simp
    · rw [hx1, h]
      simp
    · rw [hx1, h]
      simp
    · rw [hx1, h]
      simp

omit [AddCommGroup G] in
/-- The indicator function of the four cells of a rectangle has weight `4`. -/
theorem intercalateWord_weight [Fintype G] [DecidableEq G] (u u' v v' : G)
    (hu' : u' ≠ u) (hv' : v' ≠ v) :
    ∑ r, ∑ c, (if intercalateWord u u' v v' (r, c) = 0 then (0 : ℤ) else 1) = 4 := by
  have pt : ∀ r c : G,
      (if intercalateWord u u' v v' (r, c) = 0 then (0 : ℤ) else 1)
        = ((if r = u then (1 : ℤ) else 0) + (if r = u' then 1 else 0))
          * ((if c = v then (1 : ℤ) else 0) + (if c = v' then 1 else 0)) := by
    intro r c
    change (if ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
        * ((if c = v then 1 else 0) + (if c = v' then 1 else 0)) = 0
      then (0 : ℤ) else 1) = _
    rw [pair_ind (R := ZMod 2) r u u' hu', pair_ind (R := ZMod 2) c v v' hv',
      pair_ind (R := ℤ) r u u' hu', pair_ind (R := ℤ) c v v' hv']
    exact bit_ind_mul _ _
  have sA : ∑ r, ((if r = u then (1 : ℤ) else 0) + (if r = u' then 1 else 0)) = 2 := by
    rw [Finset.sum_add_distrib]
    simp
  have sB : ∑ c, ((if c = v then (1 : ℤ) else 0) + (if c = v' then 1 else 0)) = 2 := by
    rw [Finset.sum_add_distrib]
    simp
  have e0 : ∑ r, ∑ c, (if intercalateWord u u' v v' (r, c) = 0 then (0 : ℤ) else 1)
      = ∑ r, ∑ c, ((if r = u then (1 : ℤ) else 0) + (if r = u' then 1 else 0))
          * ((if c = v then (1 : ℤ) else 0) + (if c = v' then 1 else 0)) :=
    Finset.sum_congr rfl (fun r _ => Finset.sum_congr rfl (fun c _ => pt r c))
  have e1 : ∀ r, ∑ c, ((if r = u then (1 : ℤ) else 0) + (if r = u' then 1 else 0))
        * ((if c = v then (1 : ℤ) else 0) + (if c = v' then 1 else 0))
      = ((if r = u then (1 : ℤ) else 0) + (if r = u' then 1 else 0)) * 2 := by
    intro r
    rw [← Finset.mul_sum, sB]
  rw [e0, Finset.sum_congr rfl (fun r _ => e1 r), ← Finset.sum_mul, sA]
  norm_num

omit [AddCommGroup G] in
/-- **Theorem 4.15: the words of weight `4` of `C_L` are the intercalates.**  A
word of `C_L` of weight at most `4` which is nonzero at `(u, v)` is the
indicator function of an intercalate `{u, u'} × {v, v'}`. -/
theorem code_weight_four_eq [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (x : G × G → ZMod 2)
    (hx : x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
    (u v : G) (huv : x (u, v) ≠ 0)
    (hW : ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) ≤ 4) :
    ∃ u' v', u' ≠ u ∧ v' ≠ v ∧ L u v = L u' v' ∧ L u v' = L u' v ∧
      x = intercalateWord u u' v v' := by
  have hchk := (mem_ker_lineMatrix_iff L x).mp hx
  have horth := (code_iff_orth_lines L x).mp hchk
  obtain ⟨hr, hc, _⟩ := hchk
  have hsym : ∀ C : G → ZMod 2, ∑ p : G × G, x (p.1, p.2) * C (L p.1 p.2) = 0 := by
    intro C
    have h := horth (wordMap (ZMod 2) L (fun _ => 0, fun _ => 0, C))
      (LinearMap.mem_range_self _ _)
    have h' : ∑ u, ∑ v, x (u, v) * (0 + 0 + C (L u v)) = 0 := h
    rw [Fintype.sum_prod_type]
    refine Eq.trans ?_ h'
    exact Finset.sum_congr rfl (fun a _ => Finset.sum_congr rfl (fun b _ => by simp))
  have hcard : (Finset.univ.filter (fun q : G × G => x q ≠ 0)).card ≤ 4 := by
    rw [weight_eq_card x] at hW
    exact_mod_cast hW
  have hcard' : (Finset.univ.filter
      (fun p : G × G => (fun u v => x (u, v)) p.1 p.2 ≠ 0)).card ≤ 4 := hcard
  obtain ⟨u', v', hu', hv', h2, h3, h4⟩ :=
    weight_four_rectangle (fun u v => x (u, v)) hr hc u v huv hcard'
  have hL := rectangle_intercalate L (fun u v v' h => (hrow u).1 h)
    (fun v u u' h => (hcol v).1 h) (fun u v => x (u, v)) hsym u v u' v' hu' hv'
    huv h2 h3 h4 hcard'
  exact ⟨u', v', hu', hv', hL.1, hL.2,
    rectangle_word_eq x u u' v v' hu' hv' huv h2 h3 h4 hcard⟩

/-! ## Theorem 4.23 for subspaces: `Hull(C_{L*})` contains a word of weight `4`

Let `G` be an elementary abelian 2-group, `φ : G → F_2` a homomorphism with
kernel `K` and `φ(a) = 1`, and `L* = lstar a` the Latin square obtained from the
table of `G` by switching one intercalate.  The word
`w = 1_K(u) + 1_K(v) + 1_{G∖K}(L*(u,v))`, i.e. the image under `wordMap` of the
triple `(φ + 1, φ + 1, φ)`, lies in `Hull(C_{L*})` (`lstar_word_mem_hull`) and
has weight `4` (`lstar_word_weight`).  So `d(C_{L*}^⊥) ≤ d(Hull(C_{L*})) ≤ 4`
whatever the order `q` is, in contrast with `d(C_RCD(m)^⊥) = q` and
`d(Hull(C_RCD(m))) = 2q`: the minimum distances of Theorems 4.24 and 4.31 are
not invariants of the parameters alone. -/

/-- The value of the word, in terms of the integer indicators. -/
theorem lstar_word_point : ∀ a b c : ZMod 2,
    (if (a + 1) + (b + 1) + c = 0 then (0 : ℤ) else 1)
      = ((if a = 0 then 1 else 0) + (if b = 0 then 1 else 0)
          + (if c = 0 then 0 else 1)) % 2 := by
  decide

/-- **Theorem 4.23: the word has weight `4`.** -/
theorem lstar_word_weight [Fintype G] [DecidableEq G] (hG : ∀ x : G, x + x = 0)
    (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) (lstar a)
        ((fun u => φ u + 1, fun v => φ v + 1, fun t => φ t) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1) = 4 := by
  have e : ∑ u, ∑ v, (if wordMap (ZMod 2) (lstar a)
        ((fun u => φ u + 1, fun v => φ v + 1, fun t => φ t) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = ∑ u, ∑ v, (kerInd φ u + kerInd φ v + cokerInd φ (lstar a u v)) % 2 :=
    Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      lstar_word_point (φ u) (φ v) (φ (lstar a u v))))
  rw [e]
  exact lstar_weight_four hG a φ hφa

/-- **Theorem 4.23: the word lies in the hull of `C_{L*}`.** -/
theorem lstar_word_mem_hull [Fintype G] [DecidableEq G] (a : G) (φ : G →+ ZMod 2)
    (hφa : φ a = 1) :
    wordMap (ZMod 2) (lstar a)
        ((fun u => φ u + 1, fun v => φ v + 1, fun t => φ t) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
      ∈ (LinearMap.ker (parityMap (G := G) (ZMod 2))).map
          (wordMap (ZMod 2) (lstar a)) := by
  refine Submodule.mem_map.mpr ⟨_, ?_, rfl⟩
  rw [LinearMap.mem_ker]
  have hk := kerInd_sum a φ hφa
  have hS : (Fintype.card G : ℤ) = 2 * ∑ v, kerInd φ v := hk.symm
  have hc0 : ((Fintype.card G : ℕ) : ZMod 2) = 0 := by
    generalize (∑ v, kerInd φ v) = S at hS
    have e : (((Fintype.card G : ℕ) : ℤ) : ZMod 2) = ((2 * S : ℤ) : ZMod 2) :=
      congrArg Int.cast hS
    rw [Int.cast_natCast] at e
    rw [e]
    push_cast
    linear_combination (S : ZMod 2) * two_eq_zero_zmod2
  have h2 : ∀ z : ZMod 2, z + z = 0 := by decide
  refine Prod.ext ?_ ?_
  · change ∑ u, (φ u + 1) + ∑ v, (φ v + 1) = 0
    exact h2 _
  · change ∑ v, (φ v + 1) + ∑ t, φ t = 0
    rw [Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    rw [hc0]
    linear_combination (∑ v, φ v) * two_eq_zero_zmod2

/-! ## Theorem 4.24: the number `3q` of words of minimum weight of `C_RCD(m)^⊥`

`lineWord c t` is the indicator function of the line with label `t` in the
parallel class `c` (rows, columns, dyadic diagonals).  For `m ≥ 3` the set of
words of weight `q` of `C_RCD(m)^⊥` is exactly the set of the `lineWord c t`
(`rcd_dual_min_words`), these are pairwise different (`lineWord_injective`), so
there are exactly `3q = 3 · 2^m` words of minimum weight
(`rcd_dual_min_words_card`). -/

/-- The indicator function of the line of the class `c` with label `t`. -/
def lineWord [DecidableEq G] (c : LineClass) (t : G) : G × G → ZMod 2 :=
  fun p => if lineCoord c p = t then 1 else 0

/-- A line has weight `q`. -/
theorem lineWord_weight [Fintype G] [DecidableEq G] (c : LineClass) (t : G) :
    ∑ u, ∑ v, (if lineWord c t (u, v) = 0 then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ) := by
  cases c
  · exact (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      bit_ind (u = t)))).trans (row_int_sum t)
  · exact (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      bit_ind (v = t)))).trans (col_int_sum t)
  · exact (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      bit_ind (u + v = t)))).trans
        (sym_int_sum (fun u v : G => u + v) dyadic_row_bijective t)

/-- A line is a word of `C_RCD^⊥ = range wordMap`. -/
theorem lineWord_mem_range [DecidableEq G] (c : LineClass) (t : G) :
    lineWord c t ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : G => u + v)) := by
  cases c
  · refine LinearMap.mem_range.mpr ⟨(fun u => if u = t then 1 else 0, fun _ => 0, fun _ => 0), ?_⟩
    funext p
    change (if p.1 = t then (1 : ZMod 2) else 0) + 0 + 0 = if p.1 = t then 1 else 0
    rw [add_zero, add_zero]
  · refine LinearMap.mem_range.mpr ⟨(fun _ => 0, fun v => if v = t then 1 else 0, fun _ => 0), ?_⟩
    funext p
    change (0 : ZMod 2) + (if p.2 = t then 1 else 0) + 0 = if p.2 = t then 1 else 0
    rw [zero_add, add_zero]
  · refine LinearMap.mem_range.mpr ⟨(fun _ => 0, fun _ => 0, fun s => if s = t then 1 else 0), ?_⟩
    funext p
    change (0 : ZMod 2) + 0 + (if p.1 + p.2 = t then 1 else 0)
      = if p.1 + p.2 = t then 1 else 0
    rw [add_zero, zero_add]

/-- Different lines have different indicator functions (`q ≥ 2`). -/
theorem lineWord_injective [Fintype G] [DecidableEq G] (hq : 2 ≤ Fintype.card G) :
    Function.Injective (fun x : LineClass × G => lineWord x.1 x.2) := by
  have : Nontrivial G := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  rintro ⟨c, t⟩ ⟨d, s⟩ h
  have key : ∀ p : G × G, lineCoord c p = t ↔ lineCoord d p = s := by
    intro p
    have hp : lineWord c t p = lineWord d s p := congrFun h p
    unfold lineWord at hp
    by_cases c1 : lineCoord c p = t
    · by_cases c2 : lineCoord d p = s
      · exact ⟨fun _ => c2, fun _ => c1⟩
      · exfalso
        have e1 : (if lineCoord c p = t then (1 : ZMod 2) else 0) = 1 := by simp [c1]
        have e2 : (if lineCoord d p = s then (1 : ZMod 2) else 0) = 0 := by simp [c2]
        rw [e1, e2] at hp
        exact one_ne_zero hp
    · by_cases c2 : lineCoord d p = s
      · exfalso
        have e1 : (if lineCoord c p = t then (1 : ZMod 2) else 0) = 0 := by simp [c1]
        have e2 : (if lineCoord d p = s then (1 : ZMod 2) else 0) = 1 := by simp [c2]
        rw [e1, e2] at hp
        exact zero_ne_one hp
      · exact ⟨fun h1 => absurd h1 c1, fun h2 => absurd h2 c2⟩
  have hcd : c = d := by
    by_contra hne
    obtain ⟨b, hb⟩ := exists_ne s
    obtain ⟨p, hp1, hp2⟩ := lineCoord_pair c d hne t b
    have k := (key p).mp hp1
    rw [hp2] at k
    exact hb k
  obtain ⟨p, hp⟩ := lineCoord_surjective c t
  have k := key p
  rw [← hcd] at k
  have hs : lineCoord c p = s := k.mp hp
  rw [hp] at hs
  exact Prod.ext hcd hs

/-- **Theorem 4.24 (the set of words of minimum weight).**  For `m ≥ 3` the
words of weight `q` of `C_RCD(m)^⊥` are exactly the lines. -/
theorem rcd_dual_min_words (m : ℕ) (hm : 3 ≤ m) :
    {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m}
      = Set.range (fun x : LineClass × (Fin m → ZMod 2) => lineWord x.1 x.2) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  ext w
  constructor
  · rintro ⟨hw, hq⟩
    obtain ⟨t, h | h | h⟩ := rcd_dual_weight_q m hm w hw hq
    · exact ⟨(LineClass.diag, t), funext (fun p => (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.col, t), funext (fun p => (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.row, t), funext (fun p => (h p.1 p.2).symm)⟩
  · rintro ⟨⟨c, t⟩, rfl⟩
    exact ⟨lineWord_mem_range c t, (lineWord_weight c t).trans hcq⟩

/-- **Theorem 4.24: `C_RCD(m)^⊥` has exactly `3q` words of minimum weight `q`**
(`m ≥ 3`). -/
theorem rcd_dual_min_words_card (m : ℕ) (hm : 3 ≤ m) :
    Set.ncard {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m}
      = 3 * 2 ^ m := by
  have h2 : 2 ≤ Fintype.card (Fin m → ZMod 2) := by
    rw [pi_card]
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h3 : Fintype.card LineClass = 3 := rfl
  rw [rcd_dual_min_words m hm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (lineWord_injective h2), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_prod, h3, pi_card]

/-! ## Theorem 4.31: the number `3 · C(q, 2)` of words of minimum weight of the hull

`twoLineWord c s` is the indicator function of the union of the lines of the
class `c` with labels in `s`.  For `m ≥ 3` the set of words of weight `2q` of
`Hull(C_RCD(m))` is exactly the set of the `twoLineWord c s` with `|s| = 2`
(`rcd_hull_min_words`), these are pairwise different
(`twoLineWord_index_injective`), so the hull has exactly `3 · C(q, 2)` words of
minimum weight (`rcd_hull_min_words_card`). -/

/-- The indicator function of the lines of the class `c` with labels in `s`. -/
def twoLineWord [DecidableEq G] (c : LineClass) (s : Finset G) : G × G → ZMod 2 :=
  fun p => if lineCoord c p ∈ s then 1 else 0

/-- For `s = {t, t'}`. -/
theorem twoLineWord_pair [DecidableEq G] (c : LineClass) (t t' : G) (p : G × G) :
    twoLineWord c {t, t'} p
      = if lineCoord c p = t ∨ lineCoord c p = t' then 1 else 0 := by
  unfold twoLineWord
  simp [Finset.mem_insert, Finset.mem_singleton]

/-- The sum of two rows, as a word. -/
theorem twoLineWord_row_eq [DecidableEq G] (t t' : G) (hne : t ≠ t') :
    twoLineWord LineClass.row {t, t'}
      = wordMap (ZMod 2) (fun u v : G => u + v)
        ((fun u => (if u = t then 1 else 0) + (if u = t' then 1 else 0),
          fun _ => 0, fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) := by
  funext p
  rw [twoLineWord_pair LineClass.row t t' p]
  change (if p.1 = t ∨ p.1 = t' then (1 : ZMod 2) else 0)
    = ((if p.1 = t then 1 else 0) + (if p.1 = t' then 1 else 0)) + 0 + 0
  rw [add_zero, add_zero, pair_ind p.1 t t' hne.symm]

/-- The sum of two columns, as a word. -/
theorem twoLineWord_col_eq [DecidableEq G] (t t' : G) (hne : t ≠ t') :
    twoLineWord LineClass.col {t, t'}
      = wordMap (ZMod 2) (fun u v : G => u + v)
        ((fun _ => 0, fun v => (if v = t then 1 else 0) + (if v = t' then 1 else 0),
          fun _ => 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) := by
  funext p
  rw [twoLineWord_pair LineClass.col t t' p]
  change (if p.2 = t ∨ p.2 = t' then (1 : ZMod 2) else 0)
    = 0 + ((if p.2 = t then 1 else 0) + (if p.2 = t' then 1 else 0)) + 0
  rw [zero_add, add_zero, pair_ind p.2 t t' hne.symm]

/-- The sum of two dyadic diagonals, as a word. -/
theorem twoLineWord_diag_eq [DecidableEq G] (t t' : G) (hne : t ≠ t') :
    twoLineWord LineClass.diag {t, t'}
      = wordMap (ZMod 2) (fun u v : G => u + v)
        ((fun _ => 0, fun _ => 0,
          fun s => (if s = t then 1 else 0) + (if s = t' then 1 else 0)) :
          ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) := by
  funext p
  rw [twoLineWord_pair LineClass.diag t t' p]
  change (if p.1 + p.2 = t ∨ p.1 + p.2 = t' then (1 : ZMod 2) else 0)
    = 0 + 0 + ((if p.1 + p.2 = t then 1 else 0) + (if p.1 + p.2 = t' then 1 else 0))
  rw [add_zero, zero_add, pair_ind (p.1 + p.2) t t' hne.symm]

/-- The sum of two parallel lines lies in the hull. -/
theorem twoLineWord_mem_hull [Fintype G] [DecidableEq G] (c : LineClass) (t t' : G)
    (hne : t ≠ t') :
    twoLineWord c {t, t'} ∈ (LinearMap.ker (parityMap (G := G) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : G => u + v)) := by
  cases c
  · rw [twoLineWord_row_eq t t' hne]
    exact two_rows_mem_hull (fun u v : G => u + v) t t'
  · rw [twoLineWord_col_eq t t' hne]
    exact two_cols_mem_hull (fun u v : G => u + v) t t'
  · rw [twoLineWord_diag_eq t t' hne]
    exact two_syms_mem_hull (fun u v : G => u + v) t t'

/-- The sum of two parallel lines has weight `2q`. -/
theorem twoLineWord_weight [Fintype G] [DecidableEq G] (c : LineClass) (t t' : G)
    (hne : t ≠ t') :
    ∑ u, ∑ v, (if twoLineWord c {t, t'} (u, v) = 0 then (0 : ℤ) else 1)
      = 2 * (Fintype.card G : ℤ) := by
  cases c
  · rw [twoLineWord_row_eq t t' hne]
    exact two_rows_weight' (fun u v : G => u + v) t t' hne
  · rw [twoLineWord_col_eq t t' hne]
    exact two_cols_weight (fun u v : G => u + v) t t' hne
  · rw [twoLineWord_diag_eq t t' hne]
    exact two_syms_weight (fun u v : G => u + v) dyadic_row_bijective t t' hne

/-- Different pairs (class, two labels) give different words (`q ≥ 3`). -/
theorem twoLineWord_index_injective [Fintype G] [DecidableEq G]
    (hq : 3 ≤ Fintype.card G) :
    Function.Injective
      (fun x : LineClass × {s : Finset G // s.card = 2} =>
        twoLineWord x.1 x.2.1) := by
  rintro ⟨c, s, hs⟩ ⟨d, t, ht⟩ h
  have h' : twoLines c s = twoLines d t := by
    funext p
    have hp : twoLineWord c s p = twoLineWord d t p := congrFun h p
    unfold twoLineWord at hp
    unfold twoLines
    by_cases c1 : lineCoord c p ∈ s
    · by_cases c2 : lineCoord d p ∈ t
      · have e1 : (if lineCoord c p ∈ s then (-1 : ℤ) else 1) = -1 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (-1 : ℤ) else 1) = -1 := by simp [c2]
        rw [e1, e2]
      · exfalso
        have e1 : (if lineCoord c p ∈ s then (1 : ZMod 2) else 0) = 1 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (1 : ZMod 2) else 0) = 0 := by simp [c2]
        rw [e1, e2] at hp
        exact one_ne_zero hp
    · by_cases c2 : lineCoord d p ∈ t
      · exfalso
        have e1 : (if lineCoord c p ∈ s then (1 : ZMod 2) else 0) = 0 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (1 : ZMod 2) else 0) = 1 := by simp [c2]
        rw [e1, e2] at hp
        exact zero_ne_one hp
      · have e1 : (if lineCoord c p ∈ s then (-1 : ℤ) else 1) = 1 := by simp [c1]
        have e2 : (if lineCoord d p ∈ t then (-1 : ℤ) else 1) = 1 := by simp [c2]
        rw [e1, e2]
  obtain ⟨h1, h2⟩ := twoLines_injective hq c d s t hs ht h'
  subst h1
  subst h2
  rfl

/-- **Theorem 4.31 (the set of words of minimum weight of the hull).**  For
`m ≥ 3` the words of weight `2q` of `Hull(C_RCD(m))` are exactly the sums of two
parallel lines. -/
theorem rcd_hull_min_words (m : ℕ) (hm : 3 ≤ m) :
    {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 2 * (2 : ℤ) ^ m}
      = Set.range (fun x : LineClass × {s : Finset (Fin m → ZMod 2) // s.card = 2} =>
          twoLineWord x.1 x.2.1) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  ext w
  constructor
  · rintro ⟨hw, hq⟩
    obtain ⟨t, t', hne, h | h | h⟩ := rcd_hull_weight_2q m hm w hw hq
    · exact ⟨(LineClass.diag, ⟨{t, t'}, Finset.card_pair hne⟩), funext (fun p =>
        (twoLineWord_pair LineClass.diag t t' p).trans (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.col, ⟨{t, t'}, Finset.card_pair hne⟩), funext (fun p =>
        (twoLineWord_pair LineClass.col t t' p).trans (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.row, ⟨{t, t'}, Finset.card_pair hne⟩), funext (fun p =>
        (twoLineWord_pair LineClass.row t t' p).trans (h p.1 p.2).symm)⟩
  · rintro ⟨⟨c, s, hs⟩, rfl⟩
    obtain ⟨t, t', hne, rfl⟩ := Finset.card_eq_two.mp hs
    refine ⟨twoLineWord_mem_hull c t t' hne, ?_⟩
    have hwt := twoLineWord_weight c t t' hne
    rw [hcq] at hwt
    exact hwt

/-- **Theorem 4.31: `Hull(C_RCD(m))` has exactly `3 · C(q, 2)` words of minimum
weight `2q`** (`m ≥ 3`). -/
theorem rcd_hull_min_words_card (m : ℕ) (hm : 3 ≤ m) :
    Set.ncard {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ ((LinearMap.ker (parityMap (G := Fin m → ZMod 2) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 2 * (2 : ℤ) ^ m}
      = 3 * (2 ^ m).choose 2 := by
  have h3' : 3 ≤ Fintype.card (Fin m → ZMod 2) := by
    rw [pi_card]
    calc 3 ≤ 2 ^ 3 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hm
  have h3 : Fintype.card LineClass = 3 := rfl
  rw [rcd_hull_min_words m hm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (twoLineWord_index_injective h3'), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_prod, Fintype.card_finset_len, h3, pi_card]

/-! ## Theorem 3.2: the number `2q` of words of minimum weight of `C_RC^⊥`

`rcLineWord (Sum.inl t)` is the indicator function of the row `R_t` and
`rcLineWord (Sum.inr t)` that of the column `C_t`.  For `q ≥ 3` the set of words
of weight `q` of `C_RC^⊥` is exactly the set of these `2q` functions
(`rc_dual_min_words`), which are pairwise different (`rcLineWord_injective`),
so `C_RC^⊥` has exactly `2q` words of minimum weight (`rc_dual_min_words_card`).
No group structure on `G` is used. -/

omit [AddCommGroup G] in
/-- The indicator function of a row (`Sum.inl t`) or of a column (`Sum.inr t`). -/
def rcLineWord [DecidableEq G] : G ⊕ G → (G × G → ZMod 2) :=
  Sum.elim (fun t p => if p.1 = t then 1 else 0) (fun t p => if p.2 = t then 1 else 0)

omit [AddCommGroup G] in
/-- A row or a column has weight `q`. -/
theorem rcLineWord_weight [Fintype G] [DecidableEq G] (k : G ⊕ G) :
    ∑ u, ∑ v, (if rcLineWord k (u, v) = 0 then (0 : ℤ) else 1)
      = (Fintype.card G : ℤ) := by
  rcases k with t | t
  · exact (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      bit_ind (u = t)))).trans (row_int_sum t)
  · exact (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      bit_ind (v = t)))).trans (col_int_sum t)

omit [AddCommGroup G] in
/-- A row or a column is a word of `C_RC^⊥ = range rcWordMap`. -/
theorem rcLineWord_mem_range [DecidableEq G] (k : G ⊕ G) :
    rcLineWord k ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) := by
  rcases k with t | t
  · refine LinearMap.mem_range.mpr ⟨(fun u => if u = t then 1 else 0, fun _ => 0), ?_⟩
    funext p
    change (if p.1 = t then (1 : ZMod 2) else 0) + 0 = if p.1 = t then 1 else 0
    rw [add_zero]
  · refine LinearMap.mem_range.mpr ⟨(fun _ => 0, fun v => if v = t then 1 else 0), ?_⟩
    funext p
    change (0 : ZMod 2) + (if p.2 = t then 1 else 0) = if p.2 = t then 1 else 0
    rw [zero_add]

omit [AddCommGroup G] in
/-- The `2q` rows and columns have pairwise different indicator functions
(`q ≥ 2`). -/
theorem rcLineWord_injective [Fintype G] [DecidableEq G] (hq : 2 ≤ Fintype.card G) :
    Function.Injective (rcLineWord (G := G)) := by
  have hnt : Nontrivial G := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  rintro (t | t) (s | s) h
  · have hp := congrFun h (t, t)
    change (if t = t then (1 : ZMod 2) else 0) = (if t = s then 1 else 0) at hp
    by_cases c : t = s
    · exact congrArg Sum.inl c
    · exfalso
      have e1 : (if t = t then (1 : ZMod 2) else 0) = 1 := by simp
      have e2 : (if t = s then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e1, e2] at hp
      exact one_ne_zero hp
  · exfalso
    obtain ⟨b, hb⟩ := exists_ne s
    have hp := congrFun h (t, b)
    change (if t = t then (1 : ZMod 2) else 0) = (if b = s then 1 else 0) at hp
    have e1 : (if t = t then (1 : ZMod 2) else 0) = 1 := by simp
    have e2 : (if b = s then (1 : ZMod 2) else 0) = 0 := by simp [hb]
    rw [e1, e2] at hp
    exact one_ne_zero hp
  · exfalso
    obtain ⟨b, hb⟩ := exists_ne s
    have hp := congrFun h (b, t)
    change (if t = t then (1 : ZMod 2) else 0) = (if b = s then 1 else 0) at hp
    have e1 : (if t = t then (1 : ZMod 2) else 0) = 1 := by simp
    have e2 : (if b = s then (1 : ZMod 2) else 0) = 0 := by simp [hb]
    rw [e1, e2] at hp
    exact one_ne_zero hp
  · have hp := congrFun h (t, t)
    change (if t = t then (1 : ZMod 2) else 0) = (if t = s then 1 else 0) at hp
    by_cases c : t = s
    · exact congrArg Sum.inr c
    · exfalso
      have e1 : (if t = t then (1 : ZMod 2) else 0) = 1 := by simp
      have e2 : (if t = s then (1 : ZMod 2) else 0) = 0 := by simp [c]
      rw [e1, e2] at hp
      exact one_ne_zero hp

omit [AddCommGroup G] in
/-- **Theorem 3.2 (the set of words of minimum weight of `C_RC^⊥`).**  For
`q ≥ 3` the words of weight `q` are exactly the rows and the columns. -/
theorem rc_dual_min_words [Fintype G] [DecidableEq G] (hq3 : 3 ≤ Fintype.card G) :
    {w : G × G → ZMod 2 |
        w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (Fintype.card G : ℤ)}
      = Set.range (rcLineWord (G := G)) := by
  ext w
  constructor
  · rintro ⟨hw, hq⟩
    obtain ⟨t, h | h⟩ := rc_dual_weight_q hq3 w hw hq
    · exact ⟨Sum.inl t, funext (fun p => (h p.1 p.2).symm)⟩
    · exact ⟨Sum.inr t, funext (fun p => (h p.1 p.2).symm)⟩
  · rintro ⟨k, rfl⟩
    exact ⟨rcLineWord_mem_range k, rcLineWord_weight k⟩

omit [AddCommGroup G] in
/-- **Theorem 3.2: `C_RC^⊥` has exactly `2q` words of minimum weight `q`**
(`q ≥ 3`). -/
theorem rc_dual_min_words_card [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    Set.ncard {w : G × G → ZMod 2 |
        w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (Fintype.card G : ℤ)}
      = 2 * Fintype.card G := by
  classical
  rw [rc_dual_min_words hq3, ← Set.image_univ,
    Set.ncard_image_of_injective _ (rcLineWord_injective (by omega)), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_sum]
  omega

/-! ## Proposition 3.9: the natural symmetries preserve `C_RCD^⊥` and its hull

A permutation `π` of the cells acts on words by `w ↦ w ∘ π`.  For the dyadic
table `L(u,v) = u + v` on an abelian group `G`, and any field `F`:

* translations `(u, v) ↦ (u + a, v + b)`,
* the maps `(u, v) ↦ (T u, T v)` with `T` an automorphism of `G`,
* the transposition `(u, v) ↦ (v, u)`,
* the shear `(u, v) ↦ (u, u + v)` (for `G` of exponent `2`)

map `C_RCD^⊥ = range wordMap` into itself (`translate_mem_range`,
`aut_mem_range`, `swap_mem_range`, `shear_mem_range`), and also its hull
(`translate_mem_hull`, `aut_mem_hull`, `swap_mem_hull`, `shear_mem_hull`; the
last two in characteristic `2`).  The transposition and the shear generate the
group `GL(2, 2) ≅ S_3` permuting the three parallel classes, so these are the
generators of the subgroup `G² ⋊ (GL(m, 2) × S_3)` of Proposition 3.9.  Each
statement is proved by exhibiting the triple `(A', B', C')` of the transformed
word. -/

/-- The translate of a word. -/
theorem translate_word {F : Type*} [Field F]
    (x : ((G → F) × (G → F) × (G → F))) (a b : G) (p : G × G) :
    (wordMap F (fun u v : G => u + v))
        ((fun u => x.1 (u + a), fun v => x.2.1 (v + b),
          fun t => x.2.2 (t + (a + b))) : ((G → F) × (G → F) × (G → F))) p
      = (wordMap F (fun u v : G => u + v)) x (p.1 + a, p.2 + b) := by
  change x.1 (p.1 + a) + x.2.1 (p.2 + b) + x.2.2 (p.1 + p.2 + (a + b))
    = x.1 (p.1 + a) + x.2.1 (p.2 + b) + x.2.2 (p.1 + a + (p.2 + b))
  have e : p.1 + p.2 + (a + b) = p.1 + a + (p.2 + b) := by abel
  rw [e]

/-- The image of a word under an automorphism of `G`. -/
theorem aut_word {F : Type*} [Field F]
    (x : ((G → F) × (G → F) × (G → F))) (T : G ≃+ G) (p : G × G) :
    (wordMap F (fun u v : G => u + v))
        ((fun u => x.1 (T u), fun v => x.2.1 (T v), fun t => x.2.2 (T t)) :
          ((G → F) × (G → F) × (G → F))) p
      = (wordMap F (fun u v : G => u + v)) x (T p.1, T p.2) := by
  change x.1 (T p.1) + x.2.1 (T p.2) + x.2.2 (T (p.1 + p.2))
    = x.1 (T p.1) + x.2.1 (T p.2) + x.2.2 (T p.1 + T p.2)
  rw [map_add]

/-- The transpose of a word. -/
theorem swap_word {F : Type*} [Field F]
    (x : ((G → F) × (G → F) × (G → F))) (p : G × G) :
    (wordMap F (fun u v : G => u + v)) ((x.2.1, x.1, x.2.2) : ((G → F) × (G → F) × (G → F))) p
      = (wordMap F (fun u v : G => u + v)) x (p.2, p.1) := by
  change x.2.1 p.1 + x.1 p.2 + x.2.2 (p.1 + p.2)
    = x.1 p.2 + x.2.1 p.1 + x.2.2 (p.2 + p.1)
  rw [add_comm p.2 p.1]
  ring

/-- The shear of a word (`G` of exponent `2`). -/
theorem shear_word {F : Type*} [Field F] (hG : ∀ x : G, x + x = 0)
    (x : ((G → F) × (G → F) × (G → F))) (p : G × G) :
    (wordMap F (fun u v : G => u + v)) ((x.1, x.2.2, x.2.1) : ((G → F) × (G → F) × (G → F))) p
      = (wordMap F (fun u v : G => u + v)) x (p.1, p.1 + p.2) := by
  change x.1 p.1 + x.2.2 p.2 + x.2.1 (p.1 + p.2)
    = x.1 p.1 + x.2.1 (p.1 + p.2) + x.2.2 (p.1 + (p.1 + p.2))
  rw [shear_label hG p.1 p.2]
  ring

/-- **Proposition 3.9: translations preserve `C_RCD^⊥`.** -/
theorem translate_mem_range {F : Type*} [Field F] (a b : G) (w : G × G → F)
    (hw : w ∈ LinearMap.range
      (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.1 + a, p.2 + b))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  exact LinearMap.mem_range.mpr ⟨_, funext (translate_word x a b)⟩

/-- **Proposition 3.9: automorphisms of `G` preserve `C_RCD^⊥`.** -/
theorem aut_mem_range {F : Type*} [Field F] (T : G ≃+ G) (w : G × G → F)
    (hw : w ∈ LinearMap.range
      (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (T p.1, T p.2))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  exact LinearMap.mem_range.mpr ⟨_, funext (aut_word x T)⟩

/-- **Proposition 3.9: the transposition preserves `C_RCD^⊥`.** -/
theorem swap_mem_range {F : Type*} [Field F] (w : G × G → F)
    (hw : w ∈ LinearMap.range
      (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.2, p.1))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  exact LinearMap.mem_range.mpr ⟨_, funext (swap_word x)⟩

/-- **Proposition 3.9: the shear preserves `C_RCD^⊥`** (`G` of exponent `2`). -/
theorem shear_mem_range {F : Type*} [Field F] (hG : ∀ x : G, x + x = 0)
    (w : G × G → F)
    (hw : w ∈ LinearMap.range (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.1, p.1 + p.2))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  exact LinearMap.mem_range.mpr ⟨_, funext (shear_word hG x)⟩

/-- **Proposition 3.9: translations preserve the hull.** -/
theorem translate_mem_hull [Fintype G] {F : Type*} [Field F] (a b : G)
    (w : G × G → F)
    (hw : w ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.1 + a, p.2 + b)) ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  have sA : ∑ u, x.1 (u + a) = ∑ u, x.1 u := Equiv.sum_comp (Equiv.addRight a) x.1
  have sB : ∑ v, x.2.1 (v + b) = ∑ v, x.2.1 v :=
    Equiv.sum_comp (Equiv.addRight b) x.2.1
  have sC : ∑ t, x.2.2 (t + (a + b)) = ∑ t, x.2.2 t :=
    Equiv.sum_comp (Equiv.addRight (a + b)) x.2.2
  refine Submodule.mem_map.mpr ⟨
        ((fun u => x.1 (u + a), fun v => x.2.1 (v + b),
          fun t => x.2.2 (t + (a + b))) : ((G → F) × (G → F) × (G → F))), ?_,
      funext (translate_word x a b)⟩
  rw [LinearMap.mem_ker]
  refine Prod.ext ?_ ?_
  · change ∑ u, x.1 (u + a) + ∑ v, x.2.1 (v + b) = 0
    rw [sA, sB]
    exact p1
  · change ∑ v, x.2.1 (v + b) + ∑ t, x.2.2 (t + (a + b)) = 0
    rw [sB, sC]
    exact p2

/-- **Proposition 3.9: automorphisms of `G` preserve the hull.** -/
theorem aut_mem_hull [Fintype G] {F : Type*} [Field F] (T : G ≃+ G)
    (w : G × G → F)
    (hw : w ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (T p.1, T p.2)) ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  have sA : ∑ u, x.1 (T u) = ∑ u, x.1 u := Equiv.sum_comp T.toEquiv x.1
  have sB : ∑ v, x.2.1 (T v) = ∑ v, x.2.1 v := Equiv.sum_comp T.toEquiv x.2.1
  have sC : ∑ t, x.2.2 (T t) = ∑ t, x.2.2 t := Equiv.sum_comp T.toEquiv x.2.2
  refine Submodule.mem_map.mpr ⟨
        ((fun u => x.1 (T u), fun v => x.2.1 (T v), fun t => x.2.2 (T t)) :
          ((G → F) × (G → F) × (G → F))), ?_,
      funext (aut_word x T)⟩
  rw [LinearMap.mem_ker]
  refine Prod.ext ?_ ?_
  · change ∑ u, x.1 (T u) + ∑ v, x.2.1 (T v) = 0
    rw [sA, sB]
    exact p1
  · change ∑ v, x.2.1 (T v) + ∑ t, x.2.2 (T t) = 0
    rw [sB, sC]
    exact p2

/-- **Proposition 3.9: the transposition preserves the hull** (characteristic `2`). -/
theorem swap_mem_hull [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (w : G × G → F)
    (hw : w ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.2, p.1)) ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  refine Submodule.mem_map.mpr ⟨((x.2.1, x.1, x.2.2) : ((G → F) × (G → F) × (G → F))), ?_,
    funext (swap_word x)⟩
  rw [LinearMap.mem_ker]
  refine Prod.ext ?_ ?_
  · change ∑ u, x.2.1 u + ∑ v, x.1 v = 0
    linear_combination p1
  · change ∑ v, x.1 v + ∑ t, x.2.2 t = 0
    linear_combination p1 + p2 - (∑ v, x.2.1 v) * h2

/-- **Proposition 3.9: the shear preserves the hull** (`G` of exponent `2`,
characteristic `2`). -/
theorem shear_mem_hull [Fintype G] {F : Type*} [Field F] (h2 : (2 : F) = 0)
    (hG : ∀ x : G, x + x = 0) (w : G × G → F)
    (hw : w ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (p.1, p.1 + p.2)) ∈ (LinearMap.ker (parityMap (G := G) F)).map
        (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  refine Submodule.mem_map.mpr ⟨((x.1, x.2.2, x.2.1) : ((G → F) × (G → F) × (G → F))), ?_,
    funext (shear_word hG x)⟩
  rw [LinearMap.mem_ker]
  refine Prod.ext ?_ ?_
  · change ∑ u, x.1 u + ∑ v, x.2.2 v = 0
    linear_combination p1 + p2 - (∑ v, x.2.1 v) * h2
  · change ∑ v, x.2.2 v + ∑ t, x.2.1 t = 0
    linear_combination p2

/-! ## Proposition 3.9: the natural symmetries preserve `C_RCD` itself

If a permutation `e` of the cells is such that `w ↦ w ∘ e⁻¹` preserves a set of
words, then `x ↦ x ∘ e` preserves the set of vectors orthogonal to all of them
(`orth_comp_equiv`), because `⟨x ∘ e, w⟩ = ⟨x, w ∘ e⁻¹⟩`.  Applied to
`C_RCD^⊥ = range wordMap` and `C_RCD = ker Mᵀ = (C_RCD^⊥)^⊥`
(`mem_ker_lineMatrix_iff`, `code_iff_orth_lines`), the four symmetries of the
previous section preserve `C_RCD` (`translate_mem_code`, `aut_mem_code`,
`swap_mem_code`, `shear_mem_code`). -/

omit [AddCommGroup G] in
/-- `⟨x ∘ e, w⟩ = ⟨x, w ∘ e⁻¹⟩`: a permutation whose inverse preserves a set of
words preserves its orthogonal. -/
theorem orth_comp_equiv [Fintype G] {F : Type*} [Field F] (e : G × G ≃ G × G)
    (P : (G × G → F) → Prop) (hP : ∀ w, P w → P (fun p => w (e.symm p)))
    (x : G × G → F) (hx : ∀ w, P w → ∑ u, ∑ v, x (u, v) * w (u, v) = 0) :
    ∀ w, P w → ∑ u, ∑ v, x (e (u, v)) * w (u, v) = 0 := by
  intro w hw
  have h : ∑ u, ∑ v, x (u, v) * w (e.symm (u, v)) = 0 := hx _ (hP w hw)
  have e1 : ∑ u, ∑ v, x (e (u, v)) * w (u, v) = ∑ p : G × G, x (e p) * w p :=
    (Fintype.sum_prod_type (fun p : G × G => x (e p) * w p)).symm
  have e2 : ∑ p : G × G, x (e p) * w p
      = ∑ p : G × G, x (e p) * w (e.symm (e p)) :=
    Finset.sum_congr rfl (fun p _ => by rw [Equiv.symm_apply_apply])
  have e3 : ∑ p : G × G, x (e p) * w (e.symm (e p))
      = ∑ q : G × G, x q * w (e.symm q) :=
    Equiv.sum_comp e (fun q => x q * w (e.symm q))
  have e4 : ∑ q : G × G, x q * w (e.symm q)
      = ∑ u, ∑ v, x (u, v) * w (e.symm (u, v)) :=
    Fintype.sum_prod_type (fun q : G × G => x q * w (e.symm q))
  exact e1.trans (e2.trans (e3.trans (e4.trans h)))

/-- The translation `(u, v) ↦ (u + a, v + b)` as a permutation of the cells. -/
def translateEquiv (a b : G) : G × G ≃ G × G where
  toFun p := (p.1 + a, p.2 + b)
  invFun p := (p.1 + -a, p.2 + -b)
  left_inv p := by simp
  right_inv p := by simp

/-- The map `(u, v) ↦ (T u, T v)` as a permutation of the cells. -/
def autEquiv (T : G ≃+ G) : G × G ≃ G × G where
  toFun p := (T p.1, T p.2)
  invFun p := (T.symm p.1, T.symm p.2)
  left_inv p := by simp
  right_inv p := by simp

omit [AddCommGroup G] in
/-- The transposition `(u, v) ↦ (v, u)` as a permutation of the cells. -/
def swapEquiv : G × G ≃ G × G where
  toFun p := (p.2, p.1)
  invFun p := (p.2, p.1)
  left_inv _ := rfl
  right_inv _ := rfl

/-- The shear `(u, v) ↦ (u, u + v)` as a permutation of the cells (`G` of
exponent `2`; it is an involution). -/
def shearEquiv (hG : ∀ x : G, x + x = 0) : G × G ≃ G × G where
  toFun p := (p.1, p.1 + p.2)
  invFun p := (p.1, p.1 + p.2)
  left_inv p := Prod.ext rfl (shear_label hG p.1 p.2)
  right_inv p := Prod.ext rfl (shear_label hG p.1 p.2)

/-- **Proposition 3.9: translations preserve `C_RCD`.** -/
theorem translate_mem_code [Fintype G] [DecidableEq G] {F : Type*} [Field F] (a b : G)
    (x : G × G → F)
    (hx : x ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin) :
    (fun p : G × G => x (p.1 + a, p.2 + b))
      ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin := by
  have h1 := (code_iff_orth_lines (fun u v : G => u + v) x).mp
    ((mem_ker_lineMatrix_iff (fun u v : G => u + v) x).mp hx)
  refine (mem_ker_lineMatrix_iff (fun u v : G => u + v)
    (fun p : G × G => x (p.1 + a, p.2 + b))).mpr
    ((code_iff_orth_lines (fun u v : G => u + v)
      (fun p : G × G => x (p.1 + a, p.2 + b))).mpr ?_)
  exact orth_comp_equiv (translateEquiv a b)
    (fun w => w ∈ LinearMap.range (wordMap F (fun u v : G => u + v)))
    (fun w hw => translate_mem_range (-a) (-b) w hw) x h1

/-- **Proposition 3.9: automorphisms of `G` preserve `C_RCD`.** -/
theorem aut_mem_code [Fintype G] [DecidableEq G] {F : Type*} [Field F] (T : G ≃+ G)
    (x : G × G → F)
    (hx : x ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin) :
    (fun p : G × G => x (T p.1, T p.2))
      ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin := by
  have h1 := (code_iff_orth_lines (fun u v : G => u + v) x).mp
    ((mem_ker_lineMatrix_iff (fun u v : G => u + v) x).mp hx)
  refine (mem_ker_lineMatrix_iff (fun u v : G => u + v)
    (fun p : G × G => x (T p.1, T p.2))).mpr
    ((code_iff_orth_lines (fun u v : G => u + v)
      (fun p : G × G => x (T p.1, T p.2))).mpr ?_)
  exact orth_comp_equiv (autEquiv T)
    (fun w => w ∈ LinearMap.range (wordMap F (fun u v : G => u + v)))
    (fun w hw => aut_mem_range T.symm w hw) x h1

/-- **Proposition 3.9: the transposition preserves `C_RCD`.** -/
theorem swap_mem_code [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (x : G × G → F)
    (hx : x ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin) :
    (fun p : G × G => x (p.2, p.1))
      ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin := by
  have h1 := (code_iff_orth_lines (fun u v : G => u + v) x).mp
    ((mem_ker_lineMatrix_iff (fun u v : G => u + v) x).mp hx)
  refine (mem_ker_lineMatrix_iff (fun u v : G => u + v)
    (fun p : G × G => x (p.2, p.1))).mpr
    ((code_iff_orth_lines (fun u v : G => u + v)
      (fun p : G × G => x (p.2, p.1))).mpr ?_)
  exact orth_comp_equiv (swapEquiv (G := G))
    (fun w => w ∈ LinearMap.range (wordMap F (fun u v : G => u + v)))
    (fun w hw => swap_mem_range w hw) x h1

/-- **Proposition 3.9: the shear preserves `C_RCD`** (`G` of exponent `2`). -/
theorem shear_mem_code [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (hG : ∀ x : G, x + x = 0)
    (x : G × G → F)
    (hx : x ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin) :
    (fun p : G × G => x (p.1, p.1 + p.2))
      ∈ LinearMap.ker (lineMatrix F (fun u v : G => u + v)).transpose.mulVecLin := by
  have h1 := (code_iff_orth_lines (fun u v : G => u + v) x).mp
    ((mem_ker_lineMatrix_iff (fun u v : G => u + v) x).mp hx)
  refine (mem_ker_lineMatrix_iff (fun u v : G => u + v)
    (fun p : G × G => x (p.1, p.1 + p.2))).mpr
    ((code_iff_orth_lines (fun u v : G => u + v)
      (fun p : G × G => x (p.1, p.1 + p.2))).mpr ?_)
  exact orth_comp_equiv (shearEquiv hG)
    (fun w => w ∈ LinearMap.range (wordMap F (fun u v : G => u + v)))
    (fun w hw => shear_mem_range hG w hw) x h1

/-! ## Theorem 3.8: the automorphisms of `C_RC^⊥` (and of `C_RC`)

Let `q ≥ 3` and let `e` be a permutation of the cells such that `w ↦ w ∘ e`
maps `C_RC^⊥` into itself.  Composition with `e` preserves the weight
(`weight_comp_equiv`), so it maps the words of minimum weight, the `2q` rows
and columns (`rc_dual_min_words`), to rows and columns.  Hence each coordinate
of `e(u, v)` depends only on `u` or only on `v` (`coord_dichotomy`), and since
`e` is injective the two coordinates depend on different variables:

  `e(u, v) = (σ(u), τ(v))`   or   `e(u, v) = (σ(v), τ(u))`

(`rc_aut_form`).  This is the description of `Aut(C_RC) ≅ S_q ≀ S_2` of
Theorem 3.8 at the level of the permutations themselves. -/

omit [AddCommGroup G] in
/-- Composition with a permutation of the cells preserves the weight. -/
theorem weight_comp_equiv [Fintype G] (e : G × G ≃ G × G) (w : G × G → ZMod 2) :
    ∑ u, ∑ v, (if w (e (u, v)) = 0 then (0 : ℤ) else 1)
      = ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  have e1 : ∑ u, ∑ v, (if w (e (u, v)) = 0 then (0 : ℤ) else 1)
      = ∑ p : G × G, (if w (e p) = 0 then (0 : ℤ) else 1) :=
    (Fintype.sum_prod_type (fun p : G × G => if w (e p) = 0 then (0 : ℤ) else 1)).symm
  have e2 : ∑ p : G × G, (if w (e p) = 0 then (0 : ℤ) else 1)
      = ∑ p : G × G, (if w p = 0 then (0 : ℤ) else 1) :=
    Equiv.sum_comp e (fun p => if w p = 0 then (0 : ℤ) else 1)
  have e3 : ∑ p : G × G, (if w p = 0 then (0 : ℤ) else 1)
      = ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) :=
    Fintype.sum_prod_type (fun p : G × G => if w p = 0 then (0 : ℤ) else 1)
  exact e1.trans (e2.trans e3)

omit [AddCommGroup G] in
/-- The row `R_t` is the set of cells with first coordinate `t`. -/
theorem rcLineWord_inl_one [DecidableEq G] (t : G) (p : G × G) :
    rcLineWord (Sum.inl t) p = 1 ↔ p.1 = t := by
  change (if p.1 = t then (1 : ZMod 2) else 0) = 1 ↔ p.1 = t
  by_cases c : p.1 = t
  · simp [c]
  · simp [c]

omit [AddCommGroup G] in
/-- The column `C_t` is the set of cells with second coordinate `t`. -/
theorem rcLineWord_inr_one [DecidableEq G] (t : G) (p : G × G) :
    rcLineWord (Sum.inr t) p = 1 ↔ p.2 = t := by
  change (if p.2 = t then (1 : ZMod 2) else 0) = 1 ↔ p.2 = t
  by_cases c : p.2 = t
  · simp [c]
  · simp [c]

omit [AddCommGroup G] in
/-- A fibre of `φ` cannot be a row while another fibre is a column. -/
theorem fibre_row_col_absurd [Nontrivial G] (φ : G × G → G) (t0 s0 t s : G)
    (h0 : ∀ p, φ p = t0 ↔ p.1 = s0) (hs : ∀ p, φ p = t ↔ p.2 = s) : False := by
  have e1 : φ (s0, s) = t0 := (h0 (s0, s)).mpr rfl
  have e2 : φ (s0, s) = t := (hs (s0, s)).mpr rfl
  have ht : t = t0 := e2.symm.trans e1
  obtain ⟨b, hb⟩ := exists_ne s
  have e3 : φ (s0, b) = t0 := (h0 (s0, b)).mpr rfl
  have e4 : (s0, b).2 = s := (hs (s0, b)).mp (e3.trans ht.symm)
  exact hb e4

omit [AddCommGroup G] in
/-- If every fibre of `φ : G × G → G` is a row or a column, then `φ(u, v)`
depends only on `u`, or only on `v`. -/
theorem coord_dichotomy [Nontrivial G] (φ : G × G → G)
    (H : ∀ t, (∃ s, ∀ p, φ p = t ↔ p.1 = s) ∨ (∃ s, ∀ p, φ p = t ↔ p.2 = s)) :
    (∀ p q : G × G, p.1 = q.1 → φ p = φ q) ∨
      (∀ p q : G × G, p.2 = q.2 → φ p = φ q) := by
  obtain ⟨a, _, _⟩ := exists_pair_ne G
  rcases H (φ (a, a)) with ⟨s0, h0⟩ | ⟨s0, h0⟩
  · left
    intro p q hpq
    rcases H (φ p) with ⟨s, hs⟩ | ⟨s, hs⟩
    · have hp : p.1 = s := (hs p).mp rfl
      exact ((hs q).mpr (hpq.symm.trans hp)).symm
    · exact (fibre_row_col_absurd φ (φ (a, a)) s0 (φ p) s h0 hs).elim
  · right
    intro p q hpq
    rcases H (φ p) with ⟨s, hs⟩ | ⟨s, hs⟩
    · exact (fibre_row_col_absurd φ (φ p) s (φ (a, a)) s0 hs h0).elim
    · have hp : p.2 = s := (hs p).mp rfl
      exact ((hs q).mpr (hpq.symm.trans hp)).symm

omit [AddCommGroup G] in
/-- **Theorem 3.8 (the form of the automorphisms).**  Let `q ≥ 3`.  A
permutation `e` of the cells such that `w ↦ w ∘ e` maps `C_RC^⊥` into itself is
`(u, v) ↦ (σ u, τ v)` or `(u, v) ↦ (σ v, τ u)`. -/
theorem rc_aut_form [Fintype G] (hq3 : 3 ≤ Fintype.card G)
    (e : G × G ≃ G × G)
    (he : ∀ w : G × G → ZMod 2, w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) →
      (fun p => w (e p)) ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2))) :
    (∃ σ τ : G → G, ∀ p : G × G, e p = (σ p.1, τ p.2)) ∨
      (∃ σ τ : G → G, ∀ p : G × G, e p = (σ p.2, τ p.1)) := by
  classical
  have hnt : Nontrivial G := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  have key : ∀ k : G ⊕ G, ∃ j : G ⊕ G, ∀ p, rcLineWord j p = rcLineWord k (e p) := by
    intro k
    have hmem : (fun p => rcLineWord k (e p)) ∈ {w : G × G → ZMod 2 |
        w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (Fintype.card G : ℤ)} :=
      ⟨he _ (rcLineWord_mem_range k),
        (weight_comp_equiv e (rcLineWord k)).trans (rcLineWord_weight k)⟩
    rw [rc_dual_min_words hq3] at hmem
    obtain ⟨j, hj⟩ := hmem
    exact ⟨j, fun p => congrFun hj p⟩
  have HR : ∀ t, (∃ s, ∀ p, (e p).1 = t ↔ p.1 = s) ∨
      (∃ s, ∀ p, (e p).1 = t ↔ p.2 = s) := by
    intro t
    obtain ⟨j, hj⟩ := key (Sum.inl t)
    rcases j with s | s
    · left
      refine ⟨s, fun p => ?_⟩
      rw [← rcLineWord_inl_one t (e p), ← hj p, rcLineWord_inl_one s p]
    · right
      refine ⟨s, fun p => ?_⟩
      rw [← rcLineWord_inl_one t (e p), ← hj p, rcLineWord_inr_one s p]
  have HC : ∀ t, (∃ s, ∀ p, (e p).2 = t ↔ p.1 = s) ∨
      (∃ s, ∀ p, (e p).2 = t ↔ p.2 = s) := by
    intro t
    obtain ⟨j, hj⟩ := key (Sum.inr t)
    rcases j with s | s
    · left
      refine ⟨s, fun p => ?_⟩
      rw [← rcLineWord_inr_one t (e p), ← hj p, rcLineWord_inl_one s p]
    · right
      refine ⟨s, fun p => ?_⟩
      rw [← rcLineWord_inr_one t (e p), ← hj p, rcLineWord_inr_one s p]
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  rcases coord_dichotomy (fun p => (e p).1) HR with A | B
  · have hA : ∀ p q : G × G, p.1 = q.1 → (e p).1 = (e q).1 := A
    rcases coord_dichotomy (fun p => (e p).2) HC with A' | B'
    · exfalso
      have hA' : ∀ p q : G × G, p.1 = q.1 → (e p).2 = (e q).2 := A'
      have h := e.injective (Prod.ext (hA (a, a) (a, b) rfl) (hA' (a, a) (a, b) rfl))
      exact hab (congrArg Prod.snd h)
    · have hB' : ∀ p q : G × G, p.2 = q.2 → (e p).2 = (e q).2 := B'
      left
      exact ⟨fun x => (e (x, a)).1, fun y => (e (a, y)).2,
        fun p => Prod.ext (hA p (p.1, a) rfl) (hB' p (a, p.2) rfl)⟩
  · have hB : ∀ p q : G × G, p.2 = q.2 → (e p).1 = (e q).1 := B
    rcases coord_dichotomy (fun p => (e p).2) HC with A' | B'
    · have hA' : ∀ p q : G × G, p.1 = q.1 → (e p).2 = (e q).2 := A'
      right
      exact ⟨fun y => (e (a, y)).1, fun x => (e (x, a)).2,
        fun p => Prod.ext (hB p (a, p.2) rfl) (hA' p (p.1, a) rfl)⟩
    · exfalso
      have hB' : ∀ p q : G × G, p.2 = q.2 → (e p).2 = (e q).2 := B'
      have h := e.injective (Prod.ext (hB (a, a) (b, a) rfl) (hB' (a, a) (b, a) rfl))
      exact hab (congrArg Prod.fst h)

/-! ## Theorem 3.8, completed: `Aut(C_RC^⊥)` and its order `2 (q!)²`

* Conversely to `rc_aut_form`, every map `(u, v) ↦ (σ u, τ v)` and every map
  `(u, v) ↦ (σ v, τ u)` preserves `C_RC^⊥` (`rc_prod_mem_range`,
  `rc_prod_swap_mem_range`), over any field.
* In `rc_aut_form` the maps `σ, τ` are bijections (`prod_map_bijective`,
  `prod_swap_bijective`), so they can be taken in `S_G` (`rc_aut_equiv`).
* `rcAut (b, σ, τ)` is the permutation `(u, v) ↦ (σ u, τ v)` for `b = false` and
  `(u, v) ↦ (σ v, τ u)` for `b = true`.  For `q ≥ 3` the set of permutations of
  the cells preserving `C_RC^⊥` is exactly the image of `rcAut` (`rc_aut_set`),
  `rcAut` is injective (`rcAut_injective`), and so this set has
  `2 · q! · q!` elements (`rc_aut_card`): the order of `S_q ≀ S_2`. -/

omit [AddCommGroup G] in
/-- The maps `(u, v) ↦ (σ u, τ v)` preserve `C_RC^⊥`. -/
theorem rc_prod_mem_range {F : Type*} [Field F] (σ τ : G → G) (w : G × G → F)
    (hw : w ∈ LinearMap.range (rcWordMap (G := G) F)) :
    (fun p : G × G => w (σ p.1, τ p.2)) ∈ LinearMap.range (rcWordMap (G := G) F) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  refine LinearMap.mem_range.mpr ⟨(fun u => x.1 (σ u), fun v => x.2 (τ v)), ?_⟩
  funext p
  rfl

omit [AddCommGroup G] in
/-- The maps `(u, v) ↦ (σ v, τ u)` preserve `C_RC^⊥`. -/
theorem rc_prod_swap_mem_range {F : Type*} [Field F] (σ τ : G → G) (w : G × G → F)
    (hw : w ∈ LinearMap.range (rcWordMap (G := G) F)) :
    (fun p : G × G => w (σ p.2, τ p.1)) ∈ LinearMap.range (rcWordMap (G := G) F) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  refine LinearMap.mem_range.mpr ⟨(fun u => x.2 (τ u), fun v => x.1 (σ v)), ?_⟩
  funext p
  change x.2 (τ p.1) + x.1 (σ p.2) = x.1 (σ p.2) + x.2 (τ p.1)
  exact add_comm _ _

omit [AddCommGroup G] in
/-- If the permutation `e` is `(u, v) ↦ (σ u, τ v)`, then `σ` and `τ` are
bijections. -/
theorem prod_map_bijective [Nonempty G] (e : G × G ≃ G × G) (σ τ : G → G)
    (h : ∀ p : G × G, e p = (σ p.1, τ p.2)) :
    Function.Bijective σ ∧ Function.Bijective τ := by
  obtain ⟨c⟩ := ‹Nonempty G›
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro a a' haa
    have h1 : e (a, c) = e (a', c) := by
      rw [h (a, c), h (a', c)]
      exact Prod.ext haa rfl
    exact congrArg Prod.fst (e.injective h1)
  · intro y
    refine ⟨(e.symm (y, c)).1, ?_⟩
    have h1 := h (e.symm (y, c))
    rw [Equiv.apply_symm_apply] at h1
    exact (congrArg Prod.fst h1).symm
  · intro a a' haa
    have h1 : e (c, a) = e (c, a') := by
      rw [h (c, a), h (c, a')]
      exact Prod.ext rfl haa
    exact congrArg Prod.snd (e.injective h1)
  · intro y
    refine ⟨(e.symm (c, y)).2, ?_⟩
    have h1 := h (e.symm (c, y))
    rw [Equiv.apply_symm_apply] at h1
    exact (congrArg Prod.snd h1).symm

omit [AddCommGroup G] in
/-- If the permutation `e` is `(u, v) ↦ (σ v, τ u)`, then `σ` and `τ` are
bijections. -/
theorem prod_swap_bijective [Nonempty G] (e : G × G ≃ G × G) (σ τ : G → G)
    (h : ∀ p : G × G, e p = (σ p.2, τ p.1)) :
    Function.Bijective σ ∧ Function.Bijective τ := by
  obtain ⟨c⟩ := ‹Nonempty G›
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro a a' haa
    have h1 : e (c, a) = e (c, a') := by
      rw [h (c, a), h (c, a')]
      exact Prod.ext haa rfl
    exact congrArg Prod.snd (e.injective h1)
  · intro y
    refine ⟨(e.symm (y, c)).2, ?_⟩
    have h1 := h (e.symm (y, c))
    rw [Equiv.apply_symm_apply] at h1
    exact (congrArg Prod.fst h1).symm
  · intro a a' haa
    have h1 : e (a, c) = e (a', c) := by
      rw [h (a, c), h (a', c)]
      exact Prod.ext rfl haa
    exact congrArg Prod.fst (e.injective h1)
  · intro y
    refine ⟨(e.symm (c, y)).1, ?_⟩
    have h1 := h (e.symm (c, y))
    rw [Equiv.apply_symm_apply] at h1
    exact (congrArg Prod.snd h1).symm

omit [AddCommGroup G] in
/-- **Theorem 3.8.**  For `q ≥ 3`, a permutation of the cells preserving
`C_RC^⊥` is `(u, v) ↦ (σ u, τ v)` or `(u, v) ↦ (σ v, τ u)` with `σ, τ ∈ S_G`. -/
theorem rc_aut_equiv [Fintype G] (hq3 : 3 ≤ Fintype.card G) (e : G × G ≃ G × G)
    (he : ∀ w : G × G → ZMod 2, w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) →
      (fun p => w (e p)) ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2))) :
    (∃ σ τ : G ≃ G, ∀ p : G × G, e p = (σ p.1, τ p.2)) ∨
      (∃ σ τ : G ≃ G, ∀ p : G × G, e p = (σ p.2, τ p.1)) := by
  have hne : Nonempty G := Fintype.card_pos_iff.mp (by omega)
  rcases rc_aut_form hq3 e he with ⟨σ, τ, h⟩ | ⟨σ, τ, h⟩
  · left
    obtain ⟨hσ, hτ⟩ := prod_map_bijective e σ τ h
    exact ⟨Equiv.ofBijective σ hσ, Equiv.ofBijective τ hτ, fun p => h p⟩
  · right
    obtain ⟨hσ, hτ⟩ := prod_swap_bijective e σ τ h
    exact ⟨Equiv.ofBijective σ hσ, Equiv.ofBijective τ hτ, fun p => h p⟩

omit [AddCommGroup G] in
/-- The permutation `(u, v) ↦ (σ u, τ v)` (`false`) or `(u, v) ↦ (σ v, τ u)`
(`true`). -/
def rcAut : Bool × (G ≃ G) × (G ≃ G) → (G × G ≃ G × G)
  | (false, σ, τ) => Equiv.prodCongr σ τ
  | (true, σ, τ) => (Equiv.prodComm G G).trans (Equiv.prodCongr σ τ)

omit [AddCommGroup G] in
/-- **Theorem 3.8: the set of automorphisms.**  For `q ≥ 3` the permutations of
the cells preserving `C_RC^⊥` are exactly the `rcAut (b, σ, τ)`. -/
theorem rc_aut_set [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    {e : G × G ≃ G × G | ∀ w : G × G → ZMod 2,
        w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) →
          (fun p => w (e p)) ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2))}
      = Set.range (rcAut (G := G)) := by
  ext e
  constructor
  · intro he
    rcases rc_aut_equiv hq3 e he with ⟨σ, τ, h⟩ | ⟨σ, τ, h⟩
    · exact ⟨(false, σ, τ), Equiv.ext (fun p => (h p).symm)⟩
    · exact ⟨(true, σ, τ), Equiv.ext (fun p => (h p).symm)⟩
  · rintro ⟨⟨b, σ, τ⟩, rfl⟩
    rw [Set.mem_ofPred_eq]
    cases b
    · intro w hw
      exact rc_prod_mem_range σ τ w hw
    · intro w hw
      exact rc_prod_swap_mem_range σ τ w hw

omit [AddCommGroup G] in
/-- `rcAut` is injective for `q ≥ 2`. -/
theorem rcAut_injective [Nontrivial G] : Function.Injective (rcAut (G := G)) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne G
  rintro ⟨c, σ, τ⟩ ⟨c', σ', τ'⟩ h
  cases c <;> cases c'
  · have hσ : σ = σ' :=
      Equiv.ext (fun x => congrArg Prod.fst (DFunLike.congr_fun h (x, x)))
    have hτ : τ = τ' :=
      Equiv.ext (fun x => congrArg Prod.snd (DFunLike.congr_fun h (x, x)))
    rw [hσ, hτ]
  · exfalso
    have h1 : σ a = σ' a := congrArg Prod.fst (DFunLike.congr_fun h (a, a))
    have h2 : σ a = σ' b := congrArg Prod.fst (DFunLike.congr_fun h (a, b))
    exact hab (σ'.injective (h1.symm.trans h2))
  · exfalso
    have h1 : σ a = σ' a := congrArg Prod.fst (DFunLike.congr_fun h (a, a))
    have h2 : σ b = σ' a := congrArg Prod.fst (DFunLike.congr_fun h (a, b))
    exact hab (σ.injective (h1.trans h2.symm))
  · have hσ : σ = σ' :=
      Equiv.ext (fun x => congrArg Prod.fst (DFunLike.congr_fun h (x, x)))
    have hτ : τ = τ' :=
      Equiv.ext (fun x => congrArg Prod.snd (DFunLike.congr_fun h (x, x)))
    rw [hσ, hτ]

omit [AddCommGroup G] in
/-- **Theorem 3.8: `|Aut(C_RC^⊥)| = 2 (q!)²`** for `q ≥ 3`. -/
theorem rc_aut_card [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    Set.ncard {e : G × G ≃ G × G | ∀ w : G × G → ZMod 2,
        w ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2)) →
          (fun p => w (e p)) ∈ LinearMap.range (rcWordMap (G := G) (ZMod 2))}
      = 2 * (Fintype.card G).factorial * (Fintype.card G).factorial := by
  classical
  have hnt : Nontrivial G := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  rw [rc_aut_set hq3, ← Set.image_univ,
    Set.ncard_image_of_injective _ rcAut_injective, Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_prod, Fintype.card_prod, Fintype.card_bool,
    Fintype.card_perm]
  ring

/-! ## Theorem 3.10, first step: an automorphism of `C_RCD(m)^⊥` permutes the parallel classes

Let `m ≥ 2` and let `e` be a permutation of the cells such that `w ↦ w ∘ e`
maps `C_RCD(m)^⊥` into itself.  As for `C_RC`, composition with `e` preserves
the weight, so it maps the `3q` lines (`rcd_dual_min_words_two_le`) to lines.  Hence
for each of the three coordinates `k` (row, column, diagonal) every fibre of
`p ↦ lineCoord k (e p)` is a line, and therefore all these fibres are lines of
one and the same parallel class `π(k)` (`coord_trichotomy`): `e` maps every
line of the class `π(k)` into a line of the class `k`.  The map `π` is
injective (`rcd_aut_classes_two_le`): `e` permutes the three parallel classes.  This
is the reduction to the automorphisms of the net used in Theorem 3.10. -/

/-- A fibre of `φ` cannot be a line of one class while another fibre is a line
of a different class. -/
theorem fibre_lines_absurd [Nontrivial G] (φ : G × G → G) (c0 c : LineClass)
    (hne : c0 ≠ c) (t0 s0 t s : G)
    (h0 : ∀ p, φ p = t0 ↔ lineCoord c0 p = s0)
    (hs : ∀ p, φ p = t ↔ lineCoord c p = s) : False := by
  obtain ⟨p, hp1, hp2⟩ := lineCoord_pair c0 c hne s0 s
  have e1 : φ p = t0 := (h0 p).mpr hp1
  have e2 : φ p = t := (hs p).mpr hp2
  have ht : t = t0 := e2.symm.trans e1
  obtain ⟨b, hb⟩ := exists_ne s
  obtain ⟨p', hq1, hq2⟩ := lineCoord_pair c0 c hne s0 b
  have e3 : φ p' = t0 := (h0 p').mpr hq1
  have e4 : lineCoord c p' = s := (hs p').mp (e3.trans ht.symm)
  exact hb (hq2.symm.trans e4)

/-- If every fibre of `φ : G × G → G` is a line of the net, then all the fibres
are lines of one parallel class `c`, and `φ` is constant on the lines of `c`. -/
theorem coord_trichotomy [Nontrivial G] (φ : G × G → G)
    (H : ∀ t, ∃ c : LineClass, ∃ s : G, ∀ p, φ p = t ↔ lineCoord c p = s) :
    ∃ c : LineClass, ∀ p q : G × G, lineCoord c p = lineCoord c q → φ p = φ q := by
  obtain ⟨c0, s0, h0⟩ := H (φ (0, 0))
  refine ⟨c0, fun p q hpq => ?_⟩
  obtain ⟨c, s, hs⟩ := H (φ p)
  by_cases hc : c0 = c
  · have hs' : ∀ r, φ r = φ p ↔ lineCoord c0 r = s := by
      rw [hc]
      exact hs
    have hp : lineCoord c0 p = s := (hs' p).mp rfl
    exact ((hs' q).mpr (hpq.symm.trans hp)).symm
  · exact (fibre_lines_absurd φ c0 c hc (φ (0, 0)) s0 (φ p) s h0 hs).elim

/-- The line with label `t` in the class `c` is the set of cells with
`lineCoord c = t`. -/
theorem lineWord_one [DecidableEq G] (c : LineClass) (t : G) (p : G × G) :
    lineWord c t p = 1 ↔ lineCoord c p = t := by
  change (if lineCoord c p = t then (1 : ZMod 2) else 0) = 1 ↔ lineCoord c p = t
  by_cases h : lineCoord c p = t
  · simp [h]
  · simp [h]

/-- Two coordinates in different classes determine the cell. -/
theorem lineCoord_pair_inj (k k' : LineClass) (hkk : k ≠ k') (p q : G × G)
    (h1 : lineCoord k p = lineCoord k q) (h2 : lineCoord k' p = lineCoord k' q) :
    p = q := by
  cases k <;> cases k'
  · exact absurd rfl hkk
  · have a : p.1 = q.1 := h1
    have b : p.2 = q.2 := h2
    exact Prod.ext a b
  · have a : p.1 = q.1 := h1
    have b : p.1 + p.2 = q.1 + q.2 := h2
    rw [a] at b
    exact Prod.ext a (add_left_cancel b)
  · have a : p.2 = q.2 := h1
    have b : p.1 = q.1 := h2
    exact Prod.ext b a
  · exact absurd rfl hkk
  · have a : p.2 = q.2 := h1
    have b : p.1 + p.2 = q.1 + q.2 := h2
    rw [a] at b
    exact Prod.ext (add_right_cancel b) a
  · have a : p.1 + p.2 = q.1 + q.2 := h1
    have b : p.1 = q.1 := h2
    rw [b] at a
    exact Prod.ext b (add_left_cancel a)
  · have a : p.1 + p.2 = q.1 + q.2 := h1
    have b : p.2 = q.2 := h2
    rw [b] at a
    exact Prod.ext (add_right_cancel a) b
  · exact absurd rfl hkk

/-- Every line has two distinct points. -/
theorem line_two_points [Nontrivial G] (c : LineClass) :
    ∃ p q : G × G, p ≠ q ∧ lineCoord c p = lineCoord c q := by
  obtain ⟨a, ha⟩ := exists_ne (0 : G)
  cases c
  · exact ⟨(0, 0), (0, a), fun h => ha (congrArg Prod.snd h).symm, rfl⟩
  · exact ⟨(0, 0), (a, 0), fun h => ha (congrArg Prod.fst h).symm, rfl⟩
  · refine ⟨(0, 0), (a, -a), fun h => ha (congrArg Prod.fst h).symm, ?_⟩
    change (0 : G) + 0 = a + -a
    simp

/-! ## Theorem 3.10, second step: the class-preserving automorphisms

Let `e` be a permutation of the cells of the table of an abelian group `G`
which maps every row into a row, every column into a column and every diagonal
into a diagonal (the case `π = id` of `rcd_aut_classes_two_le`).  Then
`e(u, v) = (σ u, τ v)` and `ρ(u + v) = σ(u) + τ(v)` for some `ρ`: the triple
`(σ, τ, ρ)` is an autotopism of the table.  Such a triple is affine
(`autotopism_affine`): `σ = T + σ(0)`, `τ = T + τ(0)`, `ρ = T + σ(0) + τ(0)` with
`T` additive.  Hence

  `e(u, v) = (T u + a, T v + b)`  with `T` an automorphism of `G`

(`class_preserving_form`): `e` is the composition of the map `(T u, T v)` and a
translation, the first two kinds of symmetries of Proposition 3.9. -/

/-- **An autotopism of the table of an abelian group is affine.**  If
`ρ(u + v) = σ(u) + τ(v)` for all `u, v`, then `T = σ - σ(0)` is additive and
`σ = T + σ(0)`, `τ = T + τ(0)`, `ρ = T + (σ(0) + τ(0))`. -/
theorem autotopism_affine (σ τ ρ : G → G) (h : ∀ u v, ρ (u + v) = σ u + τ v) :
    ∃ T : G →+ G, (∀ u, σ u = T u + σ 0) ∧ (∀ u, τ u = T u + τ 0) ∧
      (∀ u, ρ u = T u + (σ 0 + τ 0)) := by
  have h1 : ∀ u, ρ u = σ u + τ 0 := by
    intro u
    have e := h u 0
    rw [add_zero] at e
    exact e
  have h2 : ∀ v, ρ v = σ 0 + τ v := by
    intro v
    have e := h 0 v
    rw [zero_add] at e
    exact e
  have h3 : ∀ v, τ v = σ v + τ 0 - σ 0 := by
    intro v
    rw [← h1 v, h2 v]
    abel
  have hadd : ∀ u v, σ (u + v) - σ 0 = (σ u - σ 0) + (σ v - σ 0) := by
    intro u v
    have e1 : σ (u + v) + τ 0 = σ u + τ v := (h1 (u + v)).symm.trans (h u v)
    have e2 : σ (u + v) = σ u + τ v - τ 0 := eq_sub_of_add_eq e1
    rw [e2, h3 v]
    abel
  refine ⟨AddMonoidHom.mk' (fun u => σ u - σ 0) hadd, fun u => ?_, fun u => ?_,
    fun u => ?_⟩
  · change σ u = (σ u - σ 0) + σ 0
    abel
  · change τ u = (σ u - σ 0) + τ 0
    rw [h3 u]
    abel
  · change ρ u = (σ u - σ 0) + (σ 0 + τ 0)
    rw [h1 u]
    abel

/-- **Theorem 3.10, second step.**  A permutation of the cells which maps every
line of each parallel class into a line of the same class is
`(u, v) ↦ (T u + a, T v + b)` with `T` an automorphism of `G`. -/
theorem class_preserving_form (e : G × G ≃ G × G)
    (hk : ∀ (k : LineClass) (p q : G × G),
      lineCoord k p = lineCoord k q → lineCoord k (e p) = lineCoord k (e q)) :
    ∃ (T : G →+ G) (a b : G), Function.Bijective T ∧
      ∀ p : G × G, e p = (T p.1 + a, T p.2 + b) := by
  have hr : ∀ u v : G, (e (u, v)).1 = (e (u, 0)).1 :=
    fun u v => hk LineClass.row (u, v) (u, 0) rfl
  have hc : ∀ u v : G, (e (u, v)).2 = (e (0, v)).2 :=
    fun u v => hk LineClass.col (u, v) (0, v) rfl
  have hd : ∀ u v : G,
      (e (u, v)).1 + (e (u, v)).2 = (e (u + v, 0)).1 + (e (u + v, 0)).2 :=
    fun u v => hk LineClass.diag (u, v) (u + v, 0) (add_zero (u + v)).symm
  have hρ : ∀ u v : G,
      (e (u + v, 0)).1 + (e (u + v, 0)).2 = (e (u, 0)).1 + (e (0, v)).2 := by
    intro u v
    rw [← hd u v, hr u v, hc u v]
  obtain ⟨T, hσ, hτ, _⟩ := autotopism_affine (fun u => (e (u, 0)).1)
    (fun v => (e (0, v)).2) (fun w => (e (w, 0)).1 + (e (w, 0)).2) hρ
  have hσ' : ∀ u, (e (u, 0)).1 = T u + (e (0, 0)).1 := hσ
  have hτ' : ∀ v, (e (0, v)).2 = T v + (e (0, 0)).2 := hτ
  have hform : ∀ p : G × G, e p = ((e (p.1, 0)).1, (e (0, p.2)).2) :=
    fun p => Prod.ext (hr p.1 p.2) (hc p.1 p.2)
  obtain ⟨⟨hinj, hsur⟩, _⟩ := prod_map_bijective e (fun u => (e (u, 0)).1)
    (fun v => (e (0, v)).2) hform
  refine ⟨T, (e (0, 0)).1, (e (0, 0)).2, ⟨?_, ?_⟩, fun p => ?_⟩
  · intro u v huv
    apply hinj
    change (e (u, 0)).1 = (e (v, 0)).1
    rw [hσ' u, hσ' v, huv]
  · intro y
    obtain ⟨u, hu⟩ := hsur (y + (e (0, 0)).1)
    have hu' : (e (u, 0)).1 = y + (e (0, 0)).1 := hu
    rw [hσ' u] at hu'
    exact ⟨u, add_right_cancel hu'⟩
  · exact Prod.ext ((hr p.1 p.2).trans (hσ' p.1)) ((hc p.1 p.2).trans (hτ' p.2))

/-! ## Theorem 3.10: the automorphisms of `C_RCD(m)^⊥`

The remaining step is the reduction to the class-preserving case.  For two
different parallel classes `c1, c2` the map `p ↦ (lineCoord c1 p, lineCoord c2 p)`
is a permutation of the cells (`classEquiv`); these six maps are the elements
of `GL(2, 2) ≅ S_3` of Proposition 3.9.  In a group of exponent `2` the sum of
the coordinates in two different classes is the coordinate in the third class
(`lineCoord_third`).  If `e` maps the lines of the class `π(k)` into lines of
the class `k`, with `π` injective, then `e ∘ g⁻¹` is class-preserving for
`g = classEquiv (π row) (π col)`, so by `class_preserving_form`

  `e(p) = (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)`,  `c1 ≠ c2`,

with `T` an automorphism of `G` (`aut_reduce`).  With `rcd_aut_classes_two_le`
this gives, for `m ≥ 2`: every permutation of the cells preserving `C_RCD(m)^⊥` is
of this form (`rcd_aut_form_two_le`), i.e. it lies in the group
`G² ⋊ (GL(m, 2) × S_3)` of Proposition 3.9.  This is Theorem 3.10 and
Corollary 4.26, without the hypothesis on the minimum weight words (which is
Theorem 4.24). -/

/-- In a group of exponent `2`, the coordinates in the three classes add up:
`lineCoord c1 + lineCoord c2 = lineCoord c3` for `c1, c2, c3` distinct. -/
theorem lineCoord_third (hG : ∀ x : G, x + x = 0) (c1 c2 c3 : LineClass)
    (h12 : c1 ≠ c2) (h13 : c1 ≠ c3) (h23 : c2 ≠ c3) (p : G × G) :
    lineCoord c1 p + lineCoord c2 p = lineCoord c3 p := by
  cases c1 <;> cases c2 <;> cases c3 <;>
    first
      | exact absurd rfl h12
      | exact absurd rfl h13
      | exact absurd rfl h23
      | rfl
      | exact shear_label hG p.1 p.2
      | exact add_comm p.2 p.1
      | (change p.2 + (p.1 + p.2) = p.1
         rw [add_comm p.1 p.2]
         exact shear_label hG p.2 p.1)
      | (change p.1 + p.2 + p.1 = p.2
         rw [add_comm (p.1 + p.2) p.1]
         exact shear_label hG p.1 p.2)
      | (change p.1 + p.2 + p.2 = p.1
         rw [add_assoc, hG p.2, add_zero])

/-- For two different classes, `p ↦ (lineCoord c1 p, lineCoord c2 p)` is a
permutation of the cells. -/
theorem classMap_bijective (c1 c2 : LineClass) (h : c1 ≠ c2) :
    Function.Bijective (fun p : G × G => (lineCoord c1 p, lineCoord c2 p)) := by
  constructor
  · intro p q hpq
    exact lineCoord_pair_inj c1 c2 h p q (congrArg Prod.fst hpq) (congrArg Prod.snd hpq)
  · intro y
    obtain ⟨p, h1, h2⟩ := lineCoord_pair c1 c2 h y.1 y.2
    exact ⟨p, Prod.ext h1 h2⟩

/-- The permutation `p ↦ (lineCoord c1 p, lineCoord c2 p)` of the cells. -/
noncomputable def classEquiv (c1 c2 : LineClass) (h : c1 ≠ c2) : G × G ≃ G × G :=
  Equiv.ofBijective (fun p : G × G => (lineCoord c1 p, lineCoord c2 p))
    (classMap_bijective c1 c2 h)

/-- **Theorem 3.10, the reduction.**  Let `G` have exponent `2`.  If the
permutation `e` maps every line of the class `π(k)` into a line of the class
`k`, with `π` injective, then
`e(p) = (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)` for two different
classes `c1, c2` and an automorphism `T` of `G`. -/
theorem aut_reduce (hG : ∀ x : G, x + x = 0) (e : G × G ≃ G × G)
    (π : LineClass → LineClass) (hπi : Function.Injective π)
    (hπ : ∀ (k : LineClass) (p q : G × G),
      lineCoord (π k) p = lineCoord (π k) q → lineCoord k (e p) = lineCoord k (e q)) :
    ∃ c1 c2 : LineClass, c1 ≠ c2 ∧ ∃ (T : G →+ G) (a b : G), Function.Bijective T ∧
      ∀ p : G × G, e p = (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b) := by
  have h12 : π LineClass.row ≠ π LineClass.col :=
    fun h => absurd (hπi h) (by decide)
  have h13 : π LineClass.row ≠ π LineClass.diag :=
    fun h => absurd (hπi h) (by decide)
  have h23 : π LineClass.col ≠ π LineClass.diag :=
    fun h => absurd (hπi h) (by decide)
  obtain ⟨g, hg⟩ : ∃ g : G × G ≃ G × G, ∀ p : G × G,
      g p = (lineCoord (π LineClass.row) p, lineCoord (π LineClass.col) p) :=
    ⟨classEquiv (π LineClass.row) (π LineClass.col) h12, fun _ => rfl⟩
  have hcls : ∀ (k : LineClass) (x y : G × G), lineCoord k x = lineCoord k y →
      lineCoord k ((g.symm.trans e) x) = lineCoord k ((g.symm.trans e) y) := by
    intro k x y hxy
    obtain ⟨p, rfl⟩ := g.surjective x
    obtain ⟨q, rfl⟩ := g.surjective y
    have e1 : (g.symm.trans e) (g p) = e p := by simp
    have e2 : (g.symm.trans e) (g q) = e q := by simp
    rw [e1, e2]
    apply hπ k
    rw [hg p, hg q] at hxy
    cases k
    · exact hxy
    · exact hxy
    · have t1 := lineCoord_third hG (π LineClass.row) (π LineClass.col)
        (π LineClass.diag) h12 h13 h23 p
      have t2 := lineCoord_third hG (π LineClass.row) (π LineClass.col)
        (π LineClass.diag) h12 h13 h23 q
      rw [← t1, ← t2]
      exact hxy
  obtain ⟨T, a, b, hT, hform⟩ := class_preserving_form (g.symm.trans e) hcls
  refine ⟨π LineClass.row, π LineClass.col, h12, T, a, b, hT, fun p => ?_⟩
  have h1 : (g.symm.trans e) (g p) = e p := by simp
  have h2 := hform (g p)
  rw [h1, hg p] at h2
  exact h2

/-! ## Proposition 3.9 and Theorem 3.10 as one statement

Conversely, every map `p ↦ (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)`
with `c1 ≠ c2` preserves `C_RCD^⊥` (`form_mem_range`): a word
`A(u) + B(v) + C(u + v)` is mapped to a sum of a function of `lineCoord c1`,
a function of `lineCoord c2` and a function of their sum, which is the
coordinate in the third class (`class_word_mem_range`).  Hence, for `m ≥ 2`,
a permutation of the cells preserves `C_RCD(m)^⊥` if and only if it is of this
form (`rcd_aut_iff_two_le`).  The data `(c1, c2, T, a, b)` are determined by the map
(`aut_form_unique`), so the automorphisms are parametrised by
`6 · q² · |GL(m, 2)|` tuples. -/

/-- For two different classes in a group of exponent `2`, a sum of a function
of `lineCoord c1`, a function of `lineCoord c2` and a function of their sum is
a word of `C_RCD^⊥`. -/
theorem class_word_mem_range {F : Type*} [Field F] (hG : ∀ x : G, x + x = 0)
    (c1 c2 : LineClass) (h12 : c1 ≠ c2) (f g k : G → F) :
    (fun p : G × G =>
      f (lineCoord c1 p) + g (lineCoord c2 p) + k (lineCoord c1 p + lineCoord c2 p))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  cases c1 <;> cases c2
  · exact absurd rfl h12
  · refine LinearMap.mem_range.mpr ⟨(f, g, k), funext (fun p => ?_)⟩
    change f p.1 + g p.2 + k (p.1 + p.2) = f p.1 + g p.2 + k (p.1 + p.2)
    rfl
  · refine LinearMap.mem_range.mpr ⟨(f, k, g), funext (fun p => ?_)⟩
    change f p.1 + k p.2 + g (p.1 + p.2)
      = f p.1 + g (p.1 + p.2) + k (p.1 + (p.1 + p.2))
    rw [shear_label hG p.1 p.2]
    ring
  · refine LinearMap.mem_range.mpr ⟨(g, f, k), funext (fun p => ?_)⟩
    change g p.1 + f p.2 + k (p.1 + p.2) = f p.2 + g p.1 + k (p.2 + p.1)
    rw [add_comm p.2 p.1]
    ring
  · exact absurd rfl h12
  · refine LinearMap.mem_range.mpr ⟨(k, f, g), funext (fun p => ?_)⟩
    have e : p.2 + (p.1 + p.2) = p.1 := by
      rw [add_comm p.1 p.2]
      exact shear_label hG p.2 p.1
    change k p.1 + f p.2 + g (p.1 + p.2)
      = f p.2 + g (p.1 + p.2) + k (p.2 + (p.1 + p.2))
    rw [e]
    ring
  · refine LinearMap.mem_range.mpr ⟨(g, k, f), funext (fun p => ?_)⟩
    have e : p.1 + p.2 + p.1 = p.2 := by
      rw [add_comm (p.1 + p.2) p.1]
      exact shear_label hG p.1 p.2
    change g p.1 + k p.2 + f (p.1 + p.2)
      = f (p.1 + p.2) + g p.1 + k (p.1 + p.2 + p.1)
    rw [e]
    ring
  · refine LinearMap.mem_range.mpr ⟨(k, g, f), funext (fun p => ?_)⟩
    have e : p.1 + p.2 + p.2 = p.1 := by
      rw [add_assoc, hG p.2, add_zero]
    change k p.1 + g p.2 + f (p.1 + p.2)
      = f (p.1 + p.2) + g p.2 + k (p.1 + p.2 + p.2)
    rw [e]
    ring
  · exact absurd rfl h12

/-- **Proposition 3.9 as one statement.**  Let `G` have exponent `2`.  For two
different classes `c1, c2`, an additive map `T` and `a, b ∈ G`, the map
`p ↦ (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)` preserves `C_RCD^⊥`. -/
theorem form_mem_range {F : Type*} [Field F] (hG : ∀ x : G, x + x = 0)
    (c1 c2 : LineClass) (h12 : c1 ≠ c2) (T : G →+ G) (a b : G) (w : G × G → F)
    (hw : w ∈ LinearMap.range (wordMap F (fun u v : G => u + v))) :
    (fun p : G × G => w (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b))
      ∈ LinearMap.range (wordMap F (fun u v : G => u + v)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  have e : ∀ p : G × G,
      x.1 (T (lineCoord c1 p) + a) + x.2.1 (T (lineCoord c2 p) + b)
          + x.2.2 (T (lineCoord c1 p + lineCoord c2 p) + (a + b))
        = (wordMap F (fun u v : G => u + v)) x
          (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b) := by
    intro p
    have e1 : T (lineCoord c1 p + lineCoord c2 p) + (a + b)
        = T (lineCoord c1 p) + a + (T (lineCoord c2 p) + b) := by
      rw [map_add]
      abel
    change _ = x.1 (T (lineCoord c1 p) + a) + x.2.1 (T (lineCoord c2 p) + b)
        + x.2.2 (T (lineCoord c1 p) + a + (T (lineCoord c2 p) + b))
    rw [e1]
  have key := class_word_mem_range (F := F) hG c1 c2 h12
    (fun s : G => x.1 (T s + a)) (fun s : G => x.2.1 (T s + b))
    (fun s : G => x.2.2 (T s + (a + b)))
  obtain ⟨y, hy⟩ := LinearMap.mem_range.mp key
  have hy' : (wordMap F (fun u v : G => u + v)) y = (fun p : G × G =>
      x.1 (T (lineCoord c1 p) + a) + x.2.1 (T (lineCoord c2 p) + b)
        + x.2.2 (T (lineCoord c1 p + lineCoord c2 p) + (a + b))) := hy
  exact LinearMap.mem_range.mpr ⟨y, hy'.trans (funext e)⟩

/-- **The representation is unique.**  Let `G` be nontrivial.  If
`(T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)
  = (S (lineCoord d1 p) + a', S (lineCoord d2 p) + b')` for all `p`, with `T`
injective, then `c1 = d1`, `c2 = d2`, `T = S`, `a = a'` and `b = b'`. -/
theorem aut_form_unique [Nontrivial G] (c1 c2 d1 d2 : LineClass) (T S : G →+ G)
    (hT : Function.Injective T) (a b a' b' : G)
    (h : ∀ p : G × G, (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)
      = (S (lineCoord d1 p) + a', S (lineCoord d2 p) + b')) :
    c1 = d1 ∧ c2 = d2 ∧ T = S ∧ a = a' ∧ b = b' := by
  have z : ∀ c : LineClass, lineCoord c ((0 : G), (0 : G)) = 0 := by
    intro c
    cases c
    · rfl
    · rfl
    · exact add_zero (0 : G)
  have h0 := h ((0 : G), (0 : G))
  rw [z c1, z c2, z d1, z d2] at h0
  have ha : T 0 + a = S 0 + a' := congrArg Prod.fst h0
  have hb : T 0 + b = S 0 + b' := congrArg Prod.snd h0
  rw [map_zero, map_zero, zero_add, zero_add] at ha hb
  have h1 : ∀ p : G × G, T (lineCoord c1 p) = S (lineCoord d1 p) := by
    intro p
    have hp : T (lineCoord c1 p) + a = S (lineCoord d1 p) + a' := congrArg Prod.fst (h p)
    rw [← ha] at hp
    exact add_right_cancel hp
  have h2 : ∀ p : G × G, T (lineCoord c2 p) = S (lineCoord d2 p) := by
    intro p
    have hp : T (lineCoord c2 p) + b = S (lineCoord d2 p) + b' := congrArg Prod.snd (h p)
    rw [← hb] at hp
    exact add_right_cancel hp
  have key : ∀ c d : LineClass,
      (∀ p : G × G, T (lineCoord c p) = S (lineCoord d p)) → c = d := by
    intro c d hcd
    by_contra hne
    obtain ⟨x, hx⟩ := exists_ne (0 : G)
    obtain ⟨p, hp1, hp2⟩ := lineCoord_pair c d hne x 0
    have hp := hcd p
    rw [hp1, hp2, map_zero] at hp
    exact hx (hT (hp.trans (map_zero T).symm))
  have e1 : c1 = d1 := key c1 d1 h1
  have e2 : c2 = d2 := key c2 d2 h2
  refine ⟨e1, e2, AddMonoidHom.ext (fun s => ?_), ha, hb⟩
  obtain ⟨p, hp⟩ := lineCoord_surjective c1 s
  have h1p := h1 p
  rw [← e1, hp] at h1p
  exact h1p

/-! ## Theorem 3.10 and Corollary 4.26: `|Aut(C_RCD(m)^⊥)| = 6 q² |GL(m, 2)|`

The automorphisms are parametrised by a permutation `π` of the three parallel
classes (`c1 = π row`, `c2 = π col`), an automorphism `T` of `G` and
`a, b ∈ G` (`rcdAut`).  Every pair `c1 ≠ c2` occurs (`exists_perm_rowcol`), so
for `m ≥ 2` the set of automorphisms is the range of `rcdAut`
(`rcd_aut_set_two_le`);
`rcdAut` is injective by `aut_form_unique` (`rcdAut_injective`).  Hence the
number of automorphisms is `3! · |Aut(G)| · q²` (`rcd_aut_card_two_le`), where
`Aut(G) = GL(m, 2)` is the type `G ≃+ G`. -/

/-- `LineClass` has three elements. -/
theorem lineClass_card : Fintype.card LineClass = 3 := rfl

/-- Two classes different from two given different classes are equal. -/
theorem lineClass_third : ∀ a b x y : LineClass,
    a ≠ b → x ≠ a → x ≠ b → y ≠ a → y ≠ b → x = y := by
  intro a b x y
  cases a <;> cases b <;> cases x <;> cases y <;> simp

/-- Every pair of different classes is `(π row, π col)` for a permutation `π`
of the classes. -/
theorem exists_perm_rowcol (c1 c2 : LineClass) (h : c1 ≠ c2) :
    ∃ π : Equiv.Perm LineClass, π LineClass.row = c1 ∧ π LineClass.col = c2 := by
  cases c1 <;> cases c2
  · exact absurd rfl h
  · exact ⟨Equiv.refl _, rfl, rfl⟩
  · exact ⟨Equiv.swap LineClass.col LineClass.diag, by decide, by decide⟩
  · exact ⟨Equiv.swap LineClass.row LineClass.col, by decide, by decide⟩
  · exact absurd rfl h
  · exact ⟨(Equiv.swap LineClass.row LineClass.col).trans
      (Equiv.swap LineClass.row LineClass.diag), by decide, by decide⟩
  · exact ⟨(Equiv.swap LineClass.row LineClass.col).trans
      (Equiv.swap LineClass.col LineClass.diag), by decide, by decide⟩
  · exact ⟨Equiv.swap LineClass.row LineClass.diag, by decide, by decide⟩
  · exact absurd rfl h

/-- The permutation `p ↦ (T (lineCoord (π row) p) + a, T (lineCoord (π col) p) + b)`
of the cells. -/
noncomputable def rcdAut :
    Equiv.Perm LineClass × (G ≃+ G) × G × G → (G × G ≃ G × G) :=
  fun x => (classEquiv (x.1 LineClass.row) (x.1 LineClass.col)
      (fun h => absurd (x.1.injective h) (by decide))).trans
    ((autEquiv x.2.1).trans (translateEquiv x.2.2.1 x.2.2.2))

/-- The value of `rcdAut`. -/
theorem rcdAut_apply (π : Equiv.Perm LineClass) (T : G ≃+ G) (a b : G) (p : G × G) :
    rcdAut (π, T, a, b) p
      = (T (lineCoord (π LineClass.row) p) + a, T (lineCoord (π LineClass.col) p) + b) :=
  rfl

/-- `rcdAut` is injective for a nontrivial group. -/
theorem rcdAut_injective [Nontrivial G] : Function.Injective (rcdAut (G := G)) := by
  rintro ⟨π, T, a, b⟩ ⟨π', T', a', b'⟩ h
  have hp : ∀ p : G × G,
      (T.toAddMonoidHom (lineCoord (π LineClass.row) p) + a,
        T.toAddMonoidHom (lineCoord (π LineClass.col) p) + b)
      = (T'.toAddMonoidHom (lineCoord (π' LineClass.row) p) + a',
        T'.toAddMonoidHom (lineCoord (π' LineClass.col) p) + b') := by
    intro p
    have h1 := DFunLike.congr_fun h p
    rw [rcdAut_apply, rcdAut_apply] at h1
    exact h1
  have hinj : Function.Injective T.toAddMonoidHom := T.injective
  obtain ⟨e1, e2, eT, ea, eb⟩ := aut_form_unique (π LineClass.row) (π LineClass.col)
    (π' LineClass.row) (π' LineClass.col) T.toAddMonoidHom T'.toAddMonoidHom hinj
    a b a' b' hp
  have hπ : π = π' := by
    refine Equiv.ext (fun k => ?_)
    cases k
    · exact e1
    · exact e2
    · exact lineClass_third (π LineClass.row) (π LineClass.col) (π LineClass.diag)
        (π' LineClass.diag)
        (fun h => absurd (π.injective h) (by decide))
        (fun h => absurd (π.injective h) (by decide))
        (fun h => absurd (π.injective h) (by decide))
        (fun h => absurd (π'.injective (h.trans e1)) (by decide))
        (fun h => absurd (π'.injective (h.trans e2)) (by decide))
  have hT : T = T' := by
    refine AddEquiv.ext (fun s => ?_)
    have hs : T.toAddMonoidHom s = T'.toAddMonoidHom s := DFunLike.congr_fun eT s
    exact hs
  rw [hπ, hT, ea, eb]

/-! ## Lemma 2.1 and Proposition 2.6

**Lemma 2.1.**  Let `M` be a generator matrix with linearly independent rows
(`x ↦ x M`, i.e. `Mᵀ.mulVecLin`, is injective).  The code is
`C = range Mᵀ.mulVecLin` and `C^⊥ = ker M.mulVecLin`.  Since
`ker (M Mᵀ) = (x ↦ x M)⁻¹ (C^⊥)` and `x ↦ x M` is injective with image `C`,
`dim ker (M Mᵀ) = dim (C ∩ C^⊥)`, so `rank (M Mᵀ) + dim Hull(C) = k`
(`gram_rank_hull`); this holds over every field.

**Proposition 2.6.**  For the cells `G × G` with the rows `R_u`, the columns
`C_v` and the symbol classes `T_t = {L = t}`, axiom (iv) of a net (two lines of
different classes meet in exactly one point) is exactly the Latin property
(`latin_iff_net`, `net_row_col`, `net_row_sym`, `net_col_sym`). -/

/-- **Lemma 2.1.**  If the rows of `M` are linearly independent, then
`rank (M Mᵀ) + dim (C ∩ C^⊥) = k`, where `C` is the row space of `M` and `k`
the number of rows. -/
theorem gram_rank_hull {ι κ F : Type*} [Field F] [Fintype ι] [Fintype κ]
    (M : Matrix ι κ F) (hM : Function.Injective M.transpose.mulVecLin) :
    Module.finrank F (LinearMap.range (M * M.transpose).mulVecLin)
      + Module.finrank F
        ↥(LinearMap.range M.transpose.mulVecLin ⊓ LinearMap.ker M.mulVecLin)
      = Fintype.card ι := by
  have h1 : (M * M.transpose).mulVecLin = M.mulVecLin.comp M.transpose.mulVecLin :=
    Matrix.mulVecLin_mul M M.transpose
  have h2 : LinearMap.ker (M * M.transpose).mulVecLin
      = (LinearMap.ker M.mulVecLin).comap M.transpose.mulVecLin := by
    rw [h1, LinearMap.ker_comp]
  have h3 : ((LinearMap.ker M.mulVecLin).comap M.transpose.mulVecLin).map
        M.transpose.mulVecLin
      = LinearMap.range M.transpose.mulVecLin ⊓ LinearMap.ker M.mulVecLin :=
    Submodule.map_comap_eq M.transpose.mulVecLin (LinearMap.ker M.mulVecLin)
  have h4 : Module.finrank F
        ↥((LinearMap.ker M.mulVecLin).comap M.transpose.mulVecLin)
      = Module.finrank F
        ↥(((LinearMap.ker M.mulVecLin).comap M.transpose.mulVecLin).map
          M.transpose.mulVecLin) :=
    (Submodule.equivMapOfInjective M.transpose.mulVecLin hM
      ((LinearMap.ker M.mulVecLin).comap M.transpose.mulVecLin)).finrank_eq
  have h5 := LinearMap.finrank_range_add_finrank_ker (M * M.transpose).mulVecLin
  rw [h2, h4, h3, Module.finrank_fintype_fun_eq_card] at h5
  exact h5

/-- **Lemma 2.1, with the rank of the Gram matrix.** -/
theorem gram_rank_hull' {ι κ F : Type*} [Field F] [Fintype ι] [Fintype κ]
    (M : Matrix ι κ F) (hM : Function.Injective M.transpose.mulVecLin) :
    (M * M.transpose).rank
      + Module.finrank F
        ↥(LinearMap.range M.transpose.mulVecLin ⊓ LinearMap.ker M.mulVecLin)
      = Fintype.card ι :=
  gram_rank_hull M hM

omit [AddCommGroup G] in
/-- **Proposition 2.6.**  `L` is a Latin square if and only if every symbol
class meets every row and every column in exactly one cell. -/
theorem latin_iff_net (L : G → G → G) :
    ((∀ u, Function.Bijective (L u)) ∧ ∀ v, Function.Bijective (fun u => L u v)) ↔
      ((∀ u t, ∃! v, L u v = t) ∧ ∀ v t, ∃! u, L u v = t) := by
  constructor
  · intro h
    refine ⟨fun u => ?_, fun v => ?_⟩
    · exact (Function.bijective_iff_existsUnique (L u)).mp (h.1 u)
    · exact (Function.bijective_iff_existsUnique (fun u => L u v)).mp (h.2 v)
  · intro h
    refine ⟨fun u => ?_, fun v => ?_⟩
    · exact (Function.bijective_iff_existsUnique (L u)).mpr (h.1 u)
    · exact (Function.bijective_iff_existsUnique (fun u => L u v)).mpr (h.2 v)

omit [AddCommGroup G] in
/-- **Proposition 2.6, axiom (iv):** a row and a column meet in exactly one
cell. -/
theorem net_row_col (u v : G) : ∃! p : G × G, p.1 = u ∧ p.2 = v :=
  ⟨(u, v), ⟨rfl, rfl⟩, fun _ hp => Prod.ext hp.1 hp.2⟩

omit [AddCommGroup G] in
/-- **Proposition 2.6, axiom (iv):** the row `R_u` and the symbol class `T_t`
of a Latin square meet in exactly one cell. -/
theorem net_row_sym (L : G → G → G) (hrow : ∀ u, Function.Bijective (L u)) (u t : G) :
    ∃! p : G × G, p.1 = u ∧ L p.1 p.2 = t := by
  obtain ⟨v, hv⟩ := (hrow u).2 t
  refine ⟨(u, v), ⟨rfl, hv⟩, ?_⟩
  rintro ⟨u', v'⟩ ⟨h1, h2⟩
  have h1' : u' = u := h1
  have h2' : L u v' = t := by
    rw [← h1']
    exact h2
  have hv' : v' = v := (hrow u).1 (h2'.trans hv.symm)
  exact Prod.ext h1' hv'

omit [AddCommGroup G] in
/-- **Proposition 2.6, axiom (iv):** the column `C_v` and the symbol class
`T_t` of a Latin square meet in exactly one cell. -/
theorem net_col_sym (L : G → G → G)
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (v t : G) :
    ∃! p : G × G, p.2 = v ∧ L p.1 p.2 = t := by
  obtain ⟨u, hu⟩ := (hcol v).2 t
  have hu' : L u v = t := hu
  refine ⟨(u, v), ⟨rfl, hu'⟩, ?_⟩
  rintro ⟨u', v'⟩ ⟨h1, h2⟩
  have h1' : v' = v := h1
  have h2' : L u' v = t := by
    rw [← h1']
    exact h2
  have e : (fun x => L x v) u' = (fun x => L x v) u := h2'.trans hu'.symm
  have hu'' : u' = u := (hcol v).1 e
  exact Prod.ext hu'' h1'

/-! ## The automorphisms form a group

Let `C` be a code of length `|X|` over a field and `e` a permutation of `X`
such that `w ∘ e ∈ C` for all `w ∈ C`.  The linear map `w ↦ w ∘ e` is injective
and maps `C` into `C`, hence onto `C` by dimension; so `e⁻¹` preserves `C` too
(`preserve_symm`).  Therefore the permutations preserving `C` form a subgroup
`autSubgroup C` of the symmetric group of `X`.  For `C = C_RCD(m)^⊥`, `m ≥ 2`,
this subgroup is the range of `rcdAut` and has order `6 q² |GL(m, 2)|`
(Theorem 3.10 and Corollary 4.26 as statements about a group). -/

/-- The linear map `w ↦ w ∘ e` on words. -/
def compMap {X : Type*} (F : Type*) [Field F] (e : X → X) : (X → F) →ₗ[F] (X → F) where
  toFun w := fun p => w (e p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- For a permutation `e`, the map `w ↦ w ∘ e` is injective. -/
theorem compMap_injective {X F : Type*} [Field F] (e : X ≃ X) :
    Function.Injective (compMap F e) := by
  intro w w' h
  funext p
  have h1 : w (e (e.symm p)) = w' (e (e.symm p)) := congrFun h (e.symm p)
  rw [e.apply_symm_apply] at h1
  exact h1

/-- If a permutation `e` of the coordinates preserves the code `C`, then so
does `e⁻¹`. -/
theorem preserve_symm {X F : Type*} [Field F] [Finite X] (C : Submodule F (X → F))
    (e : X ≃ X) (he : ∀ w ∈ C, (fun p => w (e p)) ∈ C) :
    ∀ w ∈ C, (fun p => w (e.symm p)) ∈ C := by
  have hle : C.map (compMap F e) ≤ C := by
    intro x hx
    obtain ⟨w, hw, rfl⟩ := Submodule.mem_map.mp hx
    exact he w hw
  have hfr : Module.finrank F ↥(C.map (compMap F e)) = Module.finrank F ↥C :=
    (Submodule.equivMapOfInjective (compMap F e) (compMap_injective e) C).finrank_eq.symm
  have heq : C.map (compMap F e) = C := Submodule.eq_of_le_of_finrank_eq hle hfr
  intro w hw
  rw [← heq] at hw
  obtain ⟨w', hw', rfl⟩ := Submodule.mem_map.mp hw
  have e1 : (fun p => (compMap F e) w' (e.symm p)) = w' :=
    funext (fun p => congrArg w' (e.apply_symm_apply p))
  exact (congrArg (fun z : X → F => z ∈ C) e1).mpr hw'

/-- The group of the permutations of the coordinates preserving the code `C`. -/
def autSubgroup {X F : Type*} [Field F] [Fintype X] (C : Submodule F (X → F)) :
    Subgroup (Equiv.Perm X) where
  carrier := {e | ∀ w ∈ C, (fun p => w (e p)) ∈ C}
  mul_mem' := by
    intro a b ha hb w hw
    exact hb (fun p => w (a p)) (ha w hw)
  one_mem' := fun _ hw => hw
  inv_mem' := by
    intro a ha
    exact preserve_symm C a ha

/-- Membership in `autSubgroup`. -/
theorem mem_autSubgroup {X F : Type*} [Field F] [Fintype X] (C : Submodule F (X → F))
    (e : Equiv.Perm X) :
    e ∈ autSubgroup C ↔ ∀ w ∈ C, (fun p => w (e p)) ∈ C :=
  Iff.rfl

/-! ## `Aut(C_L) = Aut(C_L^⊥)`

So far an automorphism was a permutation of the cells preserving `C_L^⊥`.
Here it is shown that these are exactly the permutations preserving `C_L`.

The missing ingredient is `(C^⊥)^⊥ = C` in matrix form
(`mem_range_of_orth_ker`): if `w` is orthogonal to `ker Mᵀ`, then `w` is in the
column space of `M`.  Proof: adjoin `w` to `M` as a new column, `M' = (M | w)`.
Then `ker Mᵀ ≤ ker M'ᵀ` by hypothesis, so by rank-nullity
`rank M' ≤ rank M`; as the column space of `M` is contained in that of `M'`,
they are equal, and `w` is a column of `M'`.

Hence `C_L^⊥ = {w : ⟨x, w⟩ = 0 for all x ∈ C_L}` (`range_iff_orth_code`), and
with `⟨x ∘ e, w⟩ = ⟨x, w ∘ e⁻¹⟩` (`orth_comp_equiv`) and `preserve_symm` the two
automorphism groups coincide (`autSubgroup_code_eq`), for every Latin square
and every field.  In particular `|Aut(C_RCD(m))| = 6 q² |GL(m, 2)|` for
`m ≥ 2` (`rcd_code_autSubgroup_card_two_le`). -/

/-- **`(C^⊥)^⊥ = C` in matrix form.**  A vector orthogonal to `ker Mᵀ` lies in
the column space of `M`. -/
theorem mem_range_of_orth_ker {X κ F : Type*} [Field F] [Fintype X] [Fintype κ]
    (M : Matrix X κ F) (w : X → F)
    (hw : ∀ x ∈ LinearMap.ker M.transpose.mulVecLin, ∑ p, x p * w p = 0) :
    w ∈ LinearMap.range M.mulVecLin := by
  obtain ⟨M', h1, h2⟩ : ∃ M' : Matrix X (κ ⊕ Unit) F,
      (∀ p k, M' p (Sum.inl k) = M p k) ∧ (∀ p (u : Unit), M' p (Sum.inr u) = w p) :=
    ⟨fun p => Sum.elim (M p) (fun _ => w p), fun _ _ => rfl, fun _ _ => rfl⟩
  have ha : ∀ (y : κ ⊕ Unit → F) (p : X), M'.mulVecLin y p
      = ∑ k, M p k * y (Sum.inl k) + ∑ u : Unit, w p * y (Sum.inr u) := by
    intro y p
    change ∑ j, M' p j * y j = _
    rw [Fintype.sum_sum_type]
    simp only [h1, h2]
  have hb : LinearMap.range M.mulVecLin ≤ LinearMap.range M'.mulVecLin := by
    rintro _ ⟨y, rfl⟩
    refine ⟨Sum.elim y (fun _ => 0), funext (fun p => ?_)⟩
    rw [ha]
    change ∑ k, M p k * y k + ∑ _u : Unit, w p * (0 : F) = ∑ k, M p k * y k
    simp
  have hc : LinearMap.ker M.transpose.mulVecLin
      ≤ LinearMap.ker M'.transpose.mulVecLin := by
    intro x hx
    have hx0 : M.transpose.mulVecLin x = 0 := LinearMap.mem_ker.mp hx
    refine LinearMap.mem_ker.mpr (funext (fun j => ?_))
    rcases j with k | u
    · change ∑ p, M' p (Sum.inl k) * x p = 0
      simp only [h1]
      exact congrFun hx0 k
    · change ∑ p, M' p (Sum.inr u) * x p = 0
      simp only [h2]
      have e1 : ∑ p, w p * x p = ∑ p, x p * w p :=
        Finset.sum_congr rfl (fun p _ => mul_comm (w p) (x p))
      exact e1.trans (hw x hx)
  have hd : w ∈ LinearMap.range M'.mulVecLin := by
    refine ⟨Sum.elim (fun _ => 0) (fun _ => 1), funext (fun p => ?_)⟩
    rw [ha]
    change ∑ k, M p k * (0 : F) + ∑ _u : Unit, w p * (1 : F) = w p
    simp
  have r1 := rank_nullity_transpose M
  have r2 := rank_nullity_transpose M'
  have m1 := Submodule.finrank_mono hc
  have m2 := Submodule.finrank_mono hb
  have hR : LinearMap.range M.mulVecLin = LinearMap.range M'.mulVecLin :=
    Submodule.eq_of_le_of_finrank_eq hb (by omega)
  rw [hR]
  exact hd

omit [AddCommGroup G] in
/-- **`C_L^⊥` is the orthogonal of `C_L`.** -/
theorem range_iff_orth_code [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (w : G × G → F) :
    w ∈ LinearMap.range (wordMap F L)
      ↔ ∀ x ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin,
          ∑ u, ∑ v, x (u, v) * w (u, v) = 0 := by
  constructor
  · intro hw x hx
    exact (code_iff_orth_lines L x).mp ((mem_ker_lineMatrix_iff L x).mp hx) w hw
  · intro h
    rw [← lineMatrix_range L]
    refine mem_range_of_orth_ker (lineMatrix F L) w (fun x hx => ?_)
    rw [Fintype.sum_prod_type]
    exact h x hx

omit [AddCommGroup G] in
/-- A permutation of the cells preserving `C_L^⊥` preserves `C_L`. -/
theorem code_of_dual_preserved [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (e : G × G ≃ G × G)
    (he : ∀ w ∈ LinearMap.range (wordMap F L),
      (fun p => w (e p)) ∈ LinearMap.range (wordMap F L)) :
    ∀ x ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin,
      (fun p => x (e p)) ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin := by
  have hs := preserve_symm (LinearMap.range (wordMap F L)) e he
  intro x hx
  have h1 := (code_iff_orth_lines L x).mp ((mem_ker_lineMatrix_iff L x).mp hx)
  refine (mem_ker_lineMatrix_iff L (fun p : G × G => x (e p))).mpr
    ((code_iff_orth_lines L (fun p : G × G => x (e p))).mpr ?_)
  exact orth_comp_equiv e (fun w => w ∈ LinearMap.range (wordMap F L))
    (fun w hw => hs w hw) x h1

omit [AddCommGroup G] in
/-- A permutation of the cells preserving `C_L` preserves `C_L^⊥`. -/
theorem dual_of_code_preserved [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) (e : G × G ≃ G × G)
    (he : ∀ x ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin,
      (fun p => x (e p)) ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin) :
    ∀ w ∈ LinearMap.range (wordMap F L),
      (fun p => w (e p)) ∈ LinearMap.range (wordMap F L) := by
  have hs := preserve_symm (LinearMap.ker (lineMatrix F L).transpose.mulVecLin) e he
  intro w hw
  have h0 := (range_iff_orth_code L w).mp hw
  have h0' : ∀ c : G × G → F, c ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin →
      ∑ u, ∑ v, w (u, v) * c (u, v) = 0 := by
    intro c hc
    have e0 : ∑ u, ∑ v, w (u, v) * c (u, v) = ∑ u, ∑ v, c (u, v) * w (u, v) :=
      Finset.sum_congr rfl (fun u _ =>
        Finset.sum_congr rfl (fun v _ => mul_comm (w (u, v)) (c (u, v))))
    exact e0.trans (h0 c hc)
  have h2 := orth_comp_equiv e
    (fun c => c ∈ LinearMap.ker (lineMatrix F L).transpose.mulVecLin)
    (fun c hc => hs c hc) w h0'
  refine (range_iff_orth_code L (fun p : G × G => w (e p))).mpr (fun x hx => ?_)
  have e1 : ∑ u, ∑ v, x (u, v) * w (e (u, v)) = ∑ u, ∑ v, w (e (u, v)) * x (u, v) :=
    Finset.sum_congr rfl (fun u _ =>
      Finset.sum_congr rfl (fun v _ => mul_comm (x (u, v)) (w (e (u, v)))))
  exact e1.trans (h2 x hx)

omit [AddCommGroup G] in
/-- **`Aut(C_L) = Aut(C_L^⊥)`** for every Latin square and every field. -/
theorem autSubgroup_code_eq [Fintype G] [DecidableEq G] {F : Type*} [Field F]
    (L : G → G → G) :
    autSubgroup (LinearMap.ker (lineMatrix F L).transpose.mulVecLin)
      = autSubgroup (LinearMap.range (wordMap F L)) :=
  Subgroup.ext (fun e =>
    ⟨fun h => dual_of_code_preserved L e h, fun h => code_of_dual_preserved L e h⟩)

/-! ## `Aut(C) = Aut(C^⊥)` for every code, and Theorem 3.8 for the group

The argument of the previous section does not use the net: for every matrix
`M`, the code `C = ker Mᵀ` (the vectors orthogonal to the columns of `M`) and
the column space `range M = C^⊥` have the same automorphisms
(`autSubgroup_ker_eq_range`).  The ingredients are
`x ∈ ker Mᵀ ↔ x ⊥ range M` (`ker_transpose_iff_orth`), its converse
`mem_range_of_orth_ker`, and `⟨x ∘ e, w⟩ = ⟨x, w ∘ e⁻¹⟩` (`orth_comp_perm`).

For the row-column code this gives Theorem 3.8 as a statement about groups:
`Aut(C_RC) = Aut(C_RC^⊥)` is the set of the `rcAut (b, σ, τ)` and has order
`2 (q!)²` for `q ≥ 3`. -/

/-- `⟨x ∘ e, w⟩ = ⟨x, w ∘ e⁻¹⟩` for a permutation `e` of the coordinates: if
`e⁻¹` preserves a set of words, then `e` preserves its orthogonal. -/
theorem orth_comp_perm {X F : Type*} [Field F] [Fintype X] (e : X ≃ X)
    (P : (X → F) → Prop) (hP : ∀ w, P w → P (fun p => w (e.symm p)))
    (x : X → F) (hx : ∀ w, P w → ∑ p, x p * w p = 0) :
    ∀ w, P w → ∑ p, x (e p) * w p = 0 := by
  intro w hw
  have h : ∑ p, x p * w (e.symm p) = 0 := hx _ (hP w hw)
  have e2 : ∑ p, x (e p) * w p = ∑ p, x (e p) * w (e.symm (e p)) :=
    Finset.sum_congr rfl (fun p _ => by rw [Equiv.symm_apply_apply])
  have e3 : ∑ p, x (e p) * w (e.symm (e p)) = ∑ q, x q * w (e.symm q) :=
    Equiv.sum_comp e (fun q => x q * w (e.symm q))
  exact e2.trans (e3.trans h)

/-- `ker Mᵀ` is the orthogonal of the column space of `M`. -/
theorem ker_transpose_iff_orth {X κ F : Type*} [Field F] [Fintype X] [Fintype κ]
    (M : Matrix X κ F) (x : X → F) :
    x ∈ LinearMap.ker M.transpose.mulVecLin
      ↔ ∀ w ∈ LinearMap.range M.mulVecLin, ∑ p, x p * w p = 0 := by
  classical
  constructor
  · intro hx w hw
    obtain ⟨y, rfl⟩ := LinearMap.mem_range.mp hw
    have hx0 : M.transpose.mulVecLin x = 0 := LinearMap.mem_ker.mp hx
    have hk : ∀ k, ∑ p, M p k * x p = 0 := fun k => congrFun hx0 k
    have e1 : ∑ p, x p * ∑ k, M p k * y k = ∑ p, ∑ k, x p * (M p k * y k) :=
      Finset.sum_congr rfl (fun p _ => by rw [Finset.mul_sum])
    have e2 : ∑ p, ∑ k, x p * (M p k * y k) = ∑ k, ∑ p, x p * (M p k * y k) :=
      Finset.sum_comm
    have e3 : ∑ k, ∑ p, x p * (M p k * y k) = ∑ k, (∑ p, M p k * x p) * y k :=
      Finset.sum_congr rfl (fun k _ => by
        rw [Finset.sum_mul]
        exact Finset.sum_congr rfl (fun p _ => by ring))
    have e4 : ∑ k, (∑ p, M p k * x p) * y k = 0 :=
      Finset.sum_eq_zero (fun k _ => by rw [hk k, zero_mul])
    have e0 : ∑ p, x p * M.mulVecLin y p = ∑ p, x p * ∑ k, M p k * y k := rfl
    exact e0.trans (e1.trans (e2.trans (e3.trans e4)))
  · intro h
    refine LinearMap.mem_ker.mpr (funext (fun k => ?_))
    have hcol : (fun p => M p k) ∈ LinearMap.range M.mulVecLin := by
      refine LinearMap.mem_range.mpr ⟨fun j => if j = k then 1 else 0, funext (fun p => ?_)⟩
      change ∑ j, M p j * (if j = k then (1 : F) else 0) = M p k
      simp
    have h1 : ∑ p, x p * M p k = 0 := h _ hcol
    have e1 : ∑ p, M p k * x p = ∑ p, x p * M p k :=
      Finset.sum_congr rfl (fun p _ => mul_comm (M p k) (x p))
    change ∑ p, M p k * x p = 0
    exact e1.trans h1

/-- **`Aut(C) = Aut(C^⊥)`** for `C = ker Mᵀ`, `C^⊥ = range M`. -/
theorem autSubgroup_ker_eq_range {X κ F : Type*} [Field F] [Fintype X] [Fintype κ]
    (M : Matrix X κ F) :
    autSubgroup (LinearMap.ker M.transpose.mulVecLin)
      = autSubgroup (LinearMap.range M.mulVecLin) := by
  refine Subgroup.ext (fun e => ⟨fun he => ?_, fun he => ?_⟩)
  · intro w hw
    have hs := preserve_symm (LinearMap.ker M.transpose.mulVecLin) e he
    have h0' : ∀ c : X → F, c ∈ LinearMap.ker M.transpose.mulVecLin →
        ∑ p, w p * c p = 0 := by
      intro c hc
      have e0 : ∑ p, w p * c p = ∑ p, c p * w p :=
        Finset.sum_congr rfl (fun p _ => mul_comm (w p) (c p))
      exact e0.trans ((ker_transpose_iff_orth M c).mp hc w hw)
    have h2 := orth_comp_perm e (fun c => c ∈ LinearMap.ker M.transpose.mulVecLin)
      (fun c hc => hs c hc) w h0'
    refine mem_range_of_orth_ker M (fun p => w (e p)) (fun x hx => ?_)
    have e1 : ∑ p, x p * w (e p) = ∑ p, w (e p) * x p :=
      Finset.sum_congr rfl (fun p _ => mul_comm (x p) (w (e p)))
    exact e1.trans (h2 x hx)
  · intro x hx
    have hs := preserve_symm (LinearMap.range M.mulVecLin) e he
    have h1 := (ker_transpose_iff_orth M x).mp hx
    refine (ker_transpose_iff_orth M (fun p => x (e p))).mpr ?_
    exact orth_comp_perm e (fun w => w ∈ LinearMap.range M.mulVecLin)
      (fun w hw => hs w hw) x h1

omit [AddCommGroup G] in
/-- **Theorem 3.8.**  For `q ≥ 3` the group `Aut(C_RC^⊥)` is the set of the
`rcAut (b, σ, τ)`. -/
theorem rc_autSubgroup_eq [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    ((autSubgroup (LinearMap.range (rcWordMap (G := G) (ZMod 2)))) :
      Set (Equiv.Perm (G × G)))
      = Set.range (rcAut (G := G)) :=
  rc_aut_set hq3

omit [AddCommGroup G] in
/-- **Theorem 3.8.**  For `q ≥ 3` the group `Aut(C_RC^⊥)` has order `2 (q!)²`. -/
theorem rc_autSubgroup_card [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    Set.ncard ((autSubgroup (LinearMap.range (rcWordMap (G := G) (ZMod 2)))) :
      Set (Equiv.Perm (G × G)))
      = 2 * (Fintype.card G).factorial * (Fintype.card G).factorial :=
  rc_aut_card hq3

omit [AddCommGroup G] in
/-- **`Aut(C_RC) = Aut(C_RC^⊥)`** over every field. -/
theorem rc_autSubgroup_code_eq [Fintype G] [DecidableEq G] {F : Type*} [Field F] :
    autSubgroup (LinearMap.ker (rcLineMatrix (G := G) F).transpose.mulVecLin)
      = autSubgroup (LinearMap.range (rcWordMap (G := G) F)) := by
  rw [autSubgroup_ker_eq_range, rcLineMatrix_range]

omit [AddCommGroup G] in
/-- **Theorem 3.8 for the code itself:** `|Aut(C_RC)| = 2 (q!)²` for `q ≥ 3`. -/
theorem rc_code_autSubgroup_card [Fintype G] [DecidableEq G]
    (hq3 : 3 ≤ Fintype.card G) :
    Set.ncard ((autSubgroup
        (LinearMap.ker (rcLineMatrix (G := G) (ZMod 2)).transpose.mulVecLin)) :
      Set (Equiv.Perm (G × G)))
      = 2 * (Fintype.card G).factorial * (Fintype.card G).factorial := by
  rw [rc_autSubgroup_code_eq]
  exact rc_autSubgroup_card hq3

/-! ## Moorhouse's rank formula for `p = 2`, without assumption

Let `(G, L)` be a loop with identity `e` and let
`Hom(G, F_2) = {φ : φ(L(u, v)) = φ(u) + φ(v)}` (`loopHom`), so that
`h(L) = dim Hom(G, F_2)`.  The dependencies among the `3q` checks, i.e. the
kernel of the word map `(A, B, C) ↦ A(u) + B(v) + C(L(u, v))`, are exactly the
triples `(φ + α, φ + β, φ + α + β)` with `φ ∈ Hom(G, F_2)` and `α, β ∈ F_2`
(`loopDepMap_range`): from the cells `(u, e)` and `(e, v)` one gets
`C = A + B(e)` and `B = A + A(e) + B(e)`, and then `φ = A + A(e)` is a
homomorphism.  The parametrisation is injective, so the dependency space has
dimension `h(L) + 2` (`loop_ker_finrank`, Remark 4.3 (i)) and

  `rank_2 N_3(L) = dim C_L^⊥ = 3q - 2 - h(L)`   (`moorhouse_rank_two`).

This is the equality in Moorhouse's theorem (Theorem 4.4) for `p = 2`; it was a
hypothesis in the earlier sections.  Consequently, with no assumption,
`dim C_L = q² - 3q + 2 + h(L)` (Corollary 4.5, `loop_code_dim`) and, for even
`q`, `dim Hull(C_L) = 3q - 4 - h(L)` (Theorem 4.27, `loop_hull_dim`). -/

omit [AddCommGroup G] in
/-- `Hom(G, F_2)` for the loop `(G, L)`: the maps `φ` with
`φ(L(u, v)) = φ(u) + φ(v)`. -/
def loopHom (L : G → G → G) : Submodule (ZMod 2) (G → ZMod 2) where
  carrier := {φ | ∀ u v, φ (L u v) = φ u + φ v}
  add_mem' := by
    intro a b ha hb u v
    change a (L u v) + b (L u v) = (a u + b u) + (a v + b v)
    rw [ha u v, hb u v]
    ring
  zero_mem' := by
    intro u v
    change (0 : ZMod 2) = 0 + 0
    rw [add_zero]
  smul_mem' := by
    intro c a ha u v
    change c * a (L u v) = c * a u + c * a v
    rw [ha u v]
    ring

omit [AddCommGroup G] in
/-- Membership in `loopHom`. -/
theorem mem_loopHom (L : G → G → G) (φ : G → ZMod 2) :
    φ ∈ loopHom L ↔ ∀ u v, φ (L u v) = φ u + φ v :=
  Iff.rfl

omit [AddCommGroup G] in
/-- The dependencies of a loop: `(φ, α, β) ↦ (φ + α, φ + β, φ + α + β)`. -/
def loopDepMap (L : G → G → G) :
    (loopHom L × ZMod 2 × ZMod 2) →ₗ[ZMod 2]
      ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)) where
  toFun x := (fun u => x.1.1 u + x.2.1, fun v => x.1.1 v + x.2.2,
    fun w => x.1.1 w + x.2.1 + x.2.2)
  map_add' x y := by
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · change (x.1.1 u + y.1.1 u) + (x.2.1 + y.2.1)
        = (x.1.1 u + x.2.1) + (y.1.1 u + y.2.1)
      ring
    · change (x.1.1 v + y.1.1 v) + (x.2.2 + y.2.2)
        = (x.1.1 v + x.2.2) + (y.1.1 v + y.2.2)
      ring
    · change (x.1.1 w + y.1.1 w) + (x.2.1 + y.2.1) + (x.2.2 + y.2.2)
        = (x.1.1 w + x.2.1 + x.2.2) + (y.1.1 w + y.2.1 + y.2.2)
      ring
  map_smul' c x := by
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · change c * x.1.1 u + c * x.2.1 = c * (x.1.1 u + x.2.1)
      ring
    · change c * x.1.1 v + c * x.2.2 = c * (x.1.1 v + x.2.2)
      ring
    · change c * x.1.1 w + c * x.2.1 + c * x.2.2 = c * (x.1.1 w + x.2.1 + x.2.2)
      ring

omit [AddCommGroup G] in
/-- `loopDepMap` is injective. -/
theorem loopDepMap_injective (L : G → G → G) (e : G) :
    Function.Injective (loopDepMap L) := by
  intro x y hxy
  have h1 : ∀ u, x.1.1 u + x.2.1 = y.1.1 u + y.2.1 :=
    fun u => congrFun (congrArg Prod.fst hxy) u
  have h2 : ∀ v, x.1.1 v + x.2.2 = y.1.1 v + y.2.2 :=
    fun v => congrFun (congrArg (fun z => z.2.1) hxy) v
  have h3 : ∀ w, x.1.1 w + x.2.1 + x.2.2 = y.1.1 w + y.2.1 + y.2.2 :=
    fun w => congrFun (congrArg (fun z => z.2.2) hxy) w
  have a : x.2.1 = y.2.1 := by linear_combination h3 e - h2 e
  have b : x.2.2 = y.2.2 := by linear_combination h3 e - h1 e
  have d : x.1 = y.1 := Subtype.ext (funext (fun u => by linear_combination h1 u - a))
  exact Prod.ext d (Prod.ext a b)

omit [AddCommGroup G] in
/-- **The dependencies of a loop** are exactly the triples
`(φ + α, φ + β, φ + α + β)` with `φ ∈ Hom(G, F_2)`. -/
theorem loopDepMap_range (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) :
    LinearMap.range (loopDepMap L) = LinearMap.ker (wordMap (ZMod 2) L) := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    rw [LinearMap.mem_ker]
    funext p
    have hφ : ∀ u v, x.1.1 (L u v) = x.1.1 u + x.1.1 v := (mem_loopHom L x.1.1).mp x.1.2
    change (x.1.1 p.1 + x.2.1) + (x.1.1 p.2 + x.2.2)
      + (x.1.1 (L p.1 p.2) + x.2.1 + x.2.2) = 0
    rw [hφ p.1 p.2]
    linear_combination (x.1.1 p.1 + x.1.1 p.2 + x.2.1 + x.2.2) * two_eq_zero_zmod2
  · intro y hy
    rw [LinearMap.mem_ker] at hy
    have h : ∀ u v, y.1 u + y.2.1 v + y.2.2 (L u v) = 0 :=
      fun u v => congrFun hy (u, v)
    have hγ : ∀ u, y.2.2 u = y.1 u + y.2.1 e := by
      intro u
      have e1 := h u e
      rw [hLe u] at e1
      linear_combination e1 - (y.1 u + y.2.1 e) * two_eq_zero_zmod2
    have hβ : ∀ v, y.2.1 v = y.1 v + y.2.1 e + y.1 e := by
      intro v
      have e1 := h e v
      rw [heL v, hγ v] at e1
      linear_combination e1 - (y.1 v + y.2.1 e + y.1 e) * two_eq_zero_zmod2
    have hA : ∀ u v, y.1 (L u v) = y.1 u + y.1 v + y.1 e := by
      intro u v
      have e1 := h u v
      rw [hγ (L u v), hβ v] at e1
      linear_combination e1 - (y.1 u + y.1 v + y.1 e + y.2.1 e) * two_eq_zero_zmod2
    have hφ : (fun u => y.1 u + y.1 e) ∈ loopHom L :=
      (mem_loopHom L (fun u => y.1 u + y.1 e)).mpr (fun u v => by
        linear_combination hA u v)
    refine LinearMap.mem_range.mpr ⟨(⟨fun u => y.1 u + y.1 e, hφ⟩, y.1 e, y.2.1 e), ?_⟩
    refine Prod.ext (funext fun u => ?_) (Prod.ext (funext fun v => ?_)
      (funext fun w => ?_))
    · change (y.1 u + y.1 e) + y.1 e = y.1 u
      linear_combination (y.1 e) * two_eq_zero_zmod2
    · change (y.1 v + y.1 e) + y.2.1 e = y.2.1 v
      linear_combination (-1 : ZMod 2) * hβ v
    · change (y.1 w + y.1 e) + y.1 e + y.2.1 e = y.2.2 w
      linear_combination (-1 : ZMod 2) * hγ w + (y.1 e) * two_eq_zero_zmod2

omit [AddCommGroup G] in
/-- **Remark 4.3 (i): the dependency space of a loop has dimension `h(L) + 2`.** -/
theorem loop_ker_finrank [Finite G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) :
    Module.finrank (ZMod 2) (LinearMap.ker (wordMap (ZMod 2) L))
      = Module.finrank (ZMod 2) (loopHom L) + 2 := by
  have e1 : Module.finrank (ZMod 2) (loopHom L × ZMod 2 × ZMod 2)
      = Module.finrank (ZMod 2) (loopHom L) + (1 + 1) := by
    rw [Module.finrank_prod, Module.finrank_prod, Module.finrank_self]
  have r := LinearMap.finrank_range_of_inj (loopDepMap_injective L e)
  rw [loopDepMap_range L e hLe heL] at r
  omega

omit [AddCommGroup G] in
/-- **Moorhouse's theorem for `p = 2` (the rank formula):**
`rank_2 N_3(L) = dim C_L^⊥ = 3q - 2 - h(L)` for every loop, written as
`dim C_L^⊥ + h(L) + 2 = 3q`. -/
theorem moorhouse_rank_two [Fintype G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) :
    Module.finrank (ZMod 2) (LinearMap.range (wordMap (ZMod 2) L))
        + Module.finrank (ZMod 2) (loopHom L) + 2
      = 3 * Fintype.card G := by
  have h := LinearMap.finrank_range_add_finrank_ker (wordMap (ZMod 2) L)
  have e1 : Module.finrank (ZMod 2) ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))
      = Fintype.card G + (Fintype.card G + Fintype.card G) := by
    rw [Module.finrank_prod, Module.finrank_prod, Module.finrank_fintype_fun_eq_card]
  rw [loop_ker_finrank L e hLe heL, e1] at h
  omega

omit [AddCommGroup G] in
/-- **Corollary 4.5, without assumption:** `dim C_L = q² - 3q + 2 + h(L)` for
every loop, written as `dim C_L + 3q = q² + h(L) + 2`. -/
theorem loop_code_dim [Fintype G] [DecidableEq G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v) :
    Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
        + 3 * Fintype.card G
      = Fintype.card G * Fintype.card G + Module.finrank (ZMod 2) (loopHom L) + 2 := by
  have a := code_finrank (F := ZMod 2) L
  have b := moorhouse_rank_two L e hLe heL
  linarith

omit [AddCommGroup G] in
/-- **Theorem 4.27, without assumption:** for a loop of even order `q`,
`dim Hull(C_L) = 3q - 4 - h(L)`, written as `dim Hull(C_L) + h(L) + 4 = 3q`. -/
theorem loop_hull_dim [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (k : ℕ) (hk : Fintype.card G = 2 * k) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
        + Module.finrank (ZMod 2) (loopHom L) + 4
      = 3 * Fintype.card G := by
  have a := moorhouse_rank_two L e hLe heL
  have b := hull_finrank two_eq_zero_zmod2 L hrow hcol k hk e
  omega

/-! ## Moorhouse's bound `2^{h(L)} | q`, without assumption

Let `(G, L)` be a loop of order `q` and let `φ_1, …, φ_d ∈ Hom(G, F_2)` be
linearly independent.  Then `Φ = (φ_1, …, φ_d) : G → F_2^d` is onto
(`hom_family_surjective`): a vector orthogonal to all the values of `Φ` gives a
linear relation among the `φ_i`, so by `mem_range_of_orth_ker` every vector is
a sum of values of `Φ`, and the set of values is closed under addition
(`Φ(L(u, v)) = Φ(u) + Φ(v)`) and contains `Φ(e) = 0`.  The fibres of `Φ` are
in bijection with `K = Φ⁻¹(0)` by `k ↦ L(s, k)`, so `q = 2^d |K|`
(`hom_family_card`).  With a basis of `Hom(G, F_2)`:

  `2^{h(L)}` divides `q`   (`loopHom_pow_dvd`).

This is the inequality `h(L) ≤ e` of Moorhouse's theorem (Theorem 4.4) for
`p = 2`.  For `q = 2^m` it gives `h(L) ≤ m` (`loopHom_le`) and the inequality of
Corollary 4.6, `dim C_L ≤ q² - 3q + 2 + m` (`loop_code_dim_le`), with no
assumption. -/

omit [AddCommGroup G] in
/-- Linearly independent loop homomorphisms `φ_1, …, φ_d : G → F_2` are jointly
onto `F_2^d`. -/
theorem hom_family_surjective [Finite G] {d : ℕ} (L : G → G → G) (e : G)
    (hee : L e e = e) (φ : Fin d → G → ZMod 2)
    (hφ : ∀ i u v, φ i (L u v) = φ i u + φ i v)
    (hind : ∀ c : Fin d → ZMod 2, (∀ u, ∑ i, c i * φ i u = 0) → c = 0)
    (a : Fin d → ZMod 2) : ∃ u, ∀ i, φ i u = a i := by
  have := Fintype.ofFinite G
  obtain ⟨M, hM⟩ : ∃ M : Matrix (Fin d) G (ZMod 2), ∀ i u, M i u = φ i u :=
    ⟨fun i u => φ i u, fun _ _ => rfl⟩
  have hmem : a ∈ LinearMap.range M.mulVecLin := by
    refine mem_range_of_orth_ker M a (fun x hx => ?_)
    have hx0 : M.transpose.mulVecLin x = 0 := LinearMap.mem_ker.mp hx
    have hx1 : ∀ u, ∑ i, x i * φ i u = 0 := by
      intro u
      have t : ∑ i, M i u * x i = 0 := congrFun hx0 u
      exact (Finset.sum_congr rfl (fun i _ => by rw [hM i u, mul_comm])).trans t
    have hx' : x = 0 := hind x hx1
    rw [hx']
    simp
  obtain ⟨y, hy⟩ := LinearMap.mem_range.mp hmem
  have ha : ∀ i, ∑ u, φ i u * y u = a i := by
    intro i
    have t : ∑ u, M i u * y u = a i := congrFun hy i
    rw [← t]
    exact Finset.sum_congr rfl (fun u _ => by rw [hM i u])
  have he0 : ∀ i, φ i e = 0 := by
    intro i
    have t := hφ i e e
    rw [hee] at t
    linear_combination (-1 : ZMod 2) * t
  have hadd : ∀ b b' : Fin d → ZMod 2, (∃ u, ∀ i, φ i u = b i) →
      (∃ u, ∀ i, φ i u = b' i) → ∃ u, ∀ i, φ i u = (b + b') i := by
    rintro b b' ⟨u, hu⟩ ⟨v, hv⟩
    exact ⟨L u v, fun i => (hφ i u v).trans (congrArg₂ (· + ·) (hu i) (hv i))⟩
  have hzero : ∃ u, ∀ i, φ i u = (0 : Fin d → ZMod 2) i := ⟨e, fun i => he0 i⟩
  have h01 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  have hbase : ∀ u ∈ (Finset.univ : Finset G),
      ∃ u', ∀ i, φ i u' = (fun i => φ i u * y u) i := by
    intro u _
    rcases h01 (y u) with h0 | h1
    · refine ⟨e, fun i => ?_⟩
      change φ i e = φ i u * y u
      rw [h0, mul_zero]
      exact he0 i
    · refine ⟨u, fun i => ?_⟩
      change φ i u = φ i u * y u
      rw [h1, mul_one]
  have key : ∃ u, ∀ i, φ i u = (∑ u, fun i => φ i u * y u) i :=
    Finset.sum_induction (fun u => fun i => φ i u * y u)
      (fun b => ∃ u, ∀ i, φ i u = b i) hadd hzero hbase
  have hfun : ∀ i, (∑ u, fun i => φ i u * y u) i = a i := by
    intro i
    rw [Finset.sum_apply]
    exact ha i
  obtain ⟨u, hu⟩ := key
  exact ⟨u, fun i => (hu i).trans (hfun i)⟩

omit [AddCommGroup G] in
/-- If a loop of order `q` has `d` linearly independent homomorphisms to
`F_2`, then `2^d` divides `q`. -/
theorem hom_family_card [Fintype G] {d : ℕ} (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (e : G)
    (hee : L e e = e) (φ : Fin d → G → ZMod 2)
    (hφ : ∀ i u v, φ i (L u v) = φ i u + φ i v)
    (hind : ∀ c : Fin d → ZMod 2, (∀ u, ∑ i, c i * φ i u = 0) → c = 0) :
    2 ^ d ∣ Fintype.card G := by
  choose s hs using hom_family_surjective L e hee φ hφ hind
  have hΦ : ∀ (a : Fin d → ZMod 2) (k : {k : G // ∀ i, φ i k = 0}) (i : Fin d),
      φ i (L (s a) k.1) = a i := by
    intro a k i
    rw [hφ i (s a) k.1, hs a i, k.2 i, add_zero]
  have hbij : Function.Bijective
      (fun x : (Fin d → ZMod 2) × {k : G // ∀ i, φ i k = 0} => L (s x.1) x.2.1) := by
    constructor
    · rintro ⟨a, k⟩ ⟨a', k'⟩ h
      have h' : L (s a) k.1 = L (s a') k'.1 := h
      have haa : a = a' := by
        funext i
        have t := hΦ a k i
        rw [h'] at t
        exact t.symm.trans (hΦ a' k' i)
      rw [← haa] at h'
      have hk : k.1 = k'.1 := (hrow (s a)).1 h'
      exact Prod.ext haa (Subtype.ext hk)
    · intro g
      have hsa : ∀ i, φ i (s (fun j => φ j g)) = φ i g :=
        fun i => hs (fun j => φ j g) i
      obtain ⟨k, hk⟩ := (hrow (s (fun j => φ j g))).2 g
      have hk0 : ∀ i, φ i k = 0 := by
        intro i
        have t := hφ i (s (fun j => φ j g)) k
        rw [hk, hsa i] at t
        linear_combination (-1 : ZMod 2) * t
      exact ⟨((fun j => φ j g), ⟨k, hk0⟩), hk⟩
  have hc := Nat.card_congr (Equiv.ofBijective _ hbij)
  rw [Nat.card_prod, Nat.card_eq_fintype_card (α := Fin d → ZMod 2), pi_card,
    Nat.card_eq_fintype_card (α := G)] at hc
  exact Dvd.intro _ hc

omit [AddCommGroup G] in
/-- **Moorhouse's bound for `p = 2`:** `2^{h(L)}` divides the order of the
loop. -/
theorem loopHom_pow_dvd [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (e : G) (hee : L e e = e) :
    2 ^ Module.finrank (ZMod 2) (loopHom L) ∣ Fintype.card G := by
  have b := Module.finBasis (ZMod 2) (loopHom L)
  refine hom_family_card L hrow e hee (fun i => (b i).1)
    (fun i => (mem_loopHom L (b i).1).mp (b i).2) (fun c hc => ?_)
  have li := b.linearIndependent.map' (loopHom L).subtype (Submodule.ker_subtype _)
  have hz : ∑ i, c i • ((loopHom L).subtype ∘ b) i = 0 := by
    funext u
    rw [Finset.sum_apply]
    exact hc u
  exact funext (Fintype.linearIndependent_iff.mp li c hz)

omit [AddCommGroup G] in
/-- **`h(L) ≤ m` for a loop of order `2^m`.** -/
theorem loopHom_le [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (e : G) (hee : L e e = e)
    (m : ℕ) (hq : Fintype.card G = 2 ^ m) :
    Module.finrank (ZMod 2) (loopHom L) ≤ m := by
  have h := loopHom_pow_dvd L hrow e hee
  rw [hq] at h
  have hle : 2 ^ Module.finrank (ZMod 2) (loopHom L) ≤ 2 ^ m :=
    Nat.le_of_dvd (pow_pos (by norm_num) m) h
  by_contra hlt
  push Not at hlt
  have hlt' : 2 ^ m < 2 ^ Module.finrank (ZMod 2) (loopHom L) :=
    Nat.pow_lt_pow_right (by norm_num) hlt
  exact absurd hle (Nat.not_le.mpr hlt')

omit [AddCommGroup G] in
/-- **Corollary 4.6 (the inequality), without assumption:** for a loop of
order `q = 2^m`, `dim C_L ≤ q² - 3q + 2 + m`, written as
`dim C_L + 3q ≤ q² + m + 2`. -/
theorem loop_code_dim_le [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (m : ℕ) (hq : Fintype.card G = 2 ^ m) :
    Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
        + 3 * Fintype.card G
      ≤ Fintype.card G * Fintype.card G + m + 2 := by
  have a := loop_code_dim L e hLe heL
  have b := loopHom_le L hrow e (hLe e) m hq
  linarith

/-! ## Moorhouse's theorem for `p = 2`: the case of equality, and Corollary 4.6

Let `(G, L)` be a loop of order `q = 2^m`.  If `h(L) = m`, a basis
`φ_1, …, φ_m` of `Hom(G, F_2)` gives `Φ = (φ_i) : G → F_2^m`, which is onto
(`hom_family_surjective`) and hence bijective, and `Φ(L(u, v)) = Φ(u) + Φ(v)`:
the loop is isomorphic to `F_2^m` (`loop_iso_of_hom_dim`).  Conversely, if
`Φ : G → F_2^m` is a bijection with `Φ(L(u, v)) = Φ(u) + Φ(v)`, its `m`
coordinates are linearly independent homomorphisms, so `h(L) ≥ m`, and
`h(L) ≤ m` by `loopHom_le` (`loopHom_finrank_of_iso`).

With `loop_code_dim` this is Corollary 4.6 with its case of equality, with no
assumption (`cor46_equality`): for a loop of order `2^m`,
`dim C_L = q² - 3q + 2 + m` if and only if the loop is isomorphic to `F_2^m`. -/

omit [AddCommGroup G] in
/-- A basis of `Hom(G, F_2)` as a linearly independent family of
homomorphisms. -/
theorem loopHom_family [Finite G] (L : G → G → G) :
    ∃ φ : Fin (Module.finrank (ZMod 2) (loopHom L)) → G → ZMod 2,
      (∀ i u v, φ i (L u v) = φ i u + φ i v) ∧
      ∀ c : Fin (Module.finrank (ZMod 2) (loopHom L)) → ZMod 2,
        (∀ u, ∑ i, c i * φ i u = 0) → c = 0 := by
  have b := Module.finBasis (ZMod 2) (loopHom L)
  refine ⟨fun i => (b i).1, fun i => (mem_loopHom L (b i).1).mp (b i).2,
    fun c hc => ?_⟩
  have li := b.linearIndependent.map' (loopHom L).subtype (Submodule.ker_subtype _)
  have hz : ∑ i, c i • ((loopHom L).subtype ∘ b) i = 0 := by
    funext u
    rw [Finset.sum_apply]
    exact hc u
  exact funext (Fintype.linearIndependent_iff.mp li c hz)

omit [AddCommGroup G] in
/-- In a loop of order `2^d`, `d` linearly independent homomorphisms to `F_2`
form a bijection `G → F_2^d`. -/
theorem hom_family_bijective [Fintype G] {d : ℕ} (L : G → G → G) (e : G)
    (hee : L e e = e) (φ : Fin d → G → ZMod 2)
    (hφ : ∀ i u v, φ i (L u v) = φ i u + φ i v)
    (hind : ∀ c : Fin d → ZMod 2, (∀ u, ∑ i, c i * φ i u = 0) → c = 0)
    (hq : Fintype.card G = 2 ^ d) :
    Function.Bijective (fun u : G => fun i => φ i u) := by
  refine (Fintype.bijective_iff_surjective_and_card _).mpr ⟨fun a => ?_, ?_⟩
  · obtain ⟨u, hu⟩ := hom_family_surjective L e hee φ hφ hind a
    exact ⟨u, funext hu⟩
  · rw [pi_card, hq]

omit [AddCommGroup G] in
/-- **Moorhouse's theorem for `p = 2`, the case of equality.**  A loop of
order `2^m` with `h(L) = m` is isomorphic to `F_2^m`. -/
theorem loop_iso_of_hom_dim [Fintype G] (L : G → G → G) (e : G) (hee : L e e = e)
    (m : ℕ) (hm : Module.finrank (ZMod 2) (loopHom L) = m)
    (hq : Fintype.card G = 2 ^ m) :
    ∃ Φ : G → (Fin m → ZMod 2), Function.Bijective Φ ∧
      ∀ u v, Φ (L u v) = Φ u + Φ v := by
  subst hm
  obtain ⟨φ, hφ, hind⟩ := loopHom_family L
  exact ⟨fun u i => φ i u, hom_family_bijective L e hee φ hφ hind hq,
    fun u v => funext (fun i => hφ i u v)⟩

omit [AddCommGroup G] in
/-- **Conversely**, a loop isomorphic to `F_2^m` has `h(L) = m`. -/
theorem loopHom_finrank_of_iso [Finite G] (L : G → G → G) (m : ℕ)
    (Φ : G → (Fin m → ZMod 2)) (hΦ : Function.Bijective Φ)
    (hadd : ∀ u v, Φ (L u v) = Φ u + Φ v) :
    Module.finrank (ZMod 2) (loopHom L) = m := by
  have := Fintype.ofFinite G
  have hq : Fintype.card G = 2 ^ m := by
    rw [Fintype.card_of_bijective hΦ, pi_card]
  have hrow : ∀ u, Function.Bijective (L u) := by
    intro u
    constructor
    · intro v v' h
      have t : Φ u + Φ v = Φ u + Φ v' := by
        rw [← hadd u v, ← hadd u v']
        exact congrArg Φ h
      exact hΦ.1 (add_left_cancel t)
    · intro g
      obtain ⟨v, hv⟩ := hΦ.2 (Φ g - Φ u)
      refine ⟨v, hΦ.1 ?_⟩
      rw [hadd u v, hv]
      abel
  obtain ⟨e, he⟩ := hΦ.2 0
  have hee : L e e = e := hΦ.1 (by rw [hadd e e, he, add_zero])
  obtain ⟨v, hv⟩ : ∃ v : Fin m → loopHom L, ∀ i u, (v i).1 u = Φ u i :=
    ⟨fun i => ⟨fun u => Φ u i, (mem_loopHom L (fun u => Φ u i)).mpr
      (fun u w => congrFun (hadd u w) i)⟩, fun _ _ => rfl⟩
  have li' : LinearIndependent (ZMod 2) ((loopHom L).subtype ∘ v) := by
    refine Fintype.linearIndependent_iff.mpr (fun g hg i => ?_)
    obtain ⟨u, hu⟩ := hΦ.2 (fun j => if j = i then 1 else 0)
    have t := congrFun hg u
    rw [Finset.sum_apply] at t
    have t' : ∑ j, g j * (v j).1 u = 0 := t
    simp only [hv] at t'
    rw [hu] at t'
    simp only [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at t'
    exact t'
  have li : LinearIndependent (ZMod 2) v := LinearIndependent.of_comp _ li'
  have hge := li.fintype_card_le_finrank
  rw [Fintype.card_fin] at hge
  exact le_antisymm (loopHom_le L hrow e hee m hq) hge

omit [AddCommGroup G] in
/-- **Corollary 4.6 with the case of equality, without assumption.**  For a
loop of order `q = 2^m`, `dim C_L = q² - 3q + 2 + m` (written as
`dim C_L + 3q = q² + m + 2`) if and only if the loop is isomorphic to
`F_2^m`. -/
theorem cor46_equality [Fintype G] [DecidableEq G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (m : ℕ) (hq : Fintype.card G = 2 ^ m) :
    (Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
        + 3 * Fintype.card G
      = Fintype.card G * Fintype.card G + m + 2)
    ↔ ∃ Φ : G → (Fin m → ZMod 2), Function.Bijective Φ ∧
        ∀ u v, Φ (L u v) = Φ u + Φ v := by
  have a := loop_code_dim L e hLe heL
  constructor
  · intro h
    exact loop_iso_of_hom_dim L e (hLe e) m (by linarith) hq
  · rintro ⟨Φ, hΦ, hadd⟩
    have b := loopHom_finrank_of_iso L m Φ hΦ hadd
    linarith

/-! ## Isotopy invariance, and Corollaries 4.5 and 4.6 for an arbitrary Latin square

Two Latin squares `L` on `G` and `L₀` on `H` are isotopic if there are
bijections `f, g, h : G → H` with `h(L(u, v)) = L₀(f(u), g(v))`.  Then
`w ↦ w ∘ (f × g)` maps `C_{L₀}^⊥` onto `C_L^⊥` (`isotopy_range_eq`), so the two
net codes have the same dimension (`isotopy_range_finrank`), and so have
`C_L` and `C_{L₀}` (`isotopy_code_finrank`).

Every Latin square is isotopic to a loop: with `R(u) = L(u, e₀)` and
`Lf(v) = L(e₀, v)`, the square `L(R⁻¹(u), Lf⁻¹(v))` has the two-sided identity
`L(e₀, e₀)` (`exists_loop_isotope`).  Hence the results of the previous
sections hold for every Latin square of order `q = 2^m`:
`dim C_L ≤ q² - 3q + 2 + m` (`latin_code_dim_le`), with equality if and only if
`L` is isotopic to the addition table of `F_2^m` (`latin_cor46`).  This is
Corollary 4.6 exactly as stated in the paper, with no assumption. -/

/-- The linear map `w ↦ w ∘ θ`. -/
def pullMap {X Y : Type*} (F : Type*) [Field F] (θ : X → Y) : (Y → F) →ₗ[F] (X → F) where
  toFun w := fun p => w (θ p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- For a surjection `θ`, the map `w ↦ w ∘ θ` is injective. -/
theorem pullMap_injective {X Y F : Type*} [Field F] (θ : X → Y)
    (hθ : Function.Surjective θ) : Function.Injective (pullMap F θ) := by
  intro w w' h
  funext y
  obtain ⟨x, rfl⟩ := hθ y
  exact congrFun h x

omit [AddCommGroup G] in
/-- **Isotopic squares have equivalent net codes:** `C_L^⊥` is the image of
`C_{L₀}^⊥` under `w ↦ w ∘ (f × g)`. -/
theorem isotopy_range_eq {H F : Type*} [AddCommGroup H] [Field F]
    (L : G → G → G) (L₀ : H → H → H) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = L₀ (f u) (g v)) :
    LinearMap.range (wordMap F L)
      = (LinearMap.range (wordMap F L₀)).map (pullMap F (fun p : G × G => (f p.1, g p.2))) := by
  apply le_antisymm
  · rintro _ ⟨x, rfl⟩
    refine Submodule.mem_map.mpr ⟨wordMap F L₀ (fun a => x.1 (f.symm a),
      fun b => x.2.1 (g.symm b), fun c => x.2.2 (h.symm c)),
      LinearMap.mem_range_self _ _, funext (fun p => ?_)⟩
    change x.1 (f.symm (f p.1)) + x.2.1 (g.symm (g p.2))
        + x.2.2 (h.symm (L₀ (f p.1) (g p.2)))
      = x.1 p.1 + x.2.1 p.2 + x.2.2 (L p.1 p.2)
    rw [← hiso p.1 p.2, f.symm_apply_apply, g.symm_apply_apply, h.symm_apply_apply]
  · intro w hw
    obtain ⟨w0, hw0, rfl⟩ := Submodule.mem_map.mp hw
    obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw0
    refine LinearMap.mem_range.mpr ⟨(fun u => x.1 (f u), fun v => x.2.1 (g v),
      fun t => x.2.2 (h t)), funext (fun p => ?_)⟩
    change x.1 (f p.1) + x.2.1 (g p.2) + x.2.2 (h (L p.1 p.2))
      = x.1 (f p.1) + x.2.1 (g p.2) + x.2.2 (L₀ (f p.1) (g p.2))
    rw [hiso p.1 p.2]

omit [AddCommGroup G] in
/-- **The 2-rank of the net is an isotopy invariant** (over every field). -/
theorem isotopy_range_finrank {H F : Type*} [AddCommGroup H] [Field F]
    (L : G → G → G) (L₀ : H → H → H) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = L₀ (f u) (g v)) :
    Module.finrank F (LinearMap.range (wordMap F L))
      = Module.finrank F (LinearMap.range (wordMap F L₀)) := by
  have hsurj : Function.Surjective (fun p : G × G => (f p.1, g p.2)) := by
    intro q
    exact ⟨(f.symm q.1, g.symm q.2),
      Prod.ext (f.apply_symm_apply q.1) (g.apply_symm_apply q.2)⟩
  have hfr : Module.finrank F
        ↥((LinearMap.range (wordMap F L₀)).map (pullMap F (fun p : G × G => (f p.1, g p.2))))
      = Module.finrank F ↥(LinearMap.range (wordMap F L₀)) :=
    (Submodule.equivMapOfInjective (pullMap F (fun p : G × G => (f p.1, g p.2)))
      (pullMap_injective _ hsurj) (LinearMap.range (wordMap F L₀))).finrank_eq.symm
  rw [isotopy_range_eq (F := F) L L₀ f g h hiso]
  exact hfr

omit [AddCommGroup G] in
/-- **`dim C_L` is an isotopy invariant.** -/
theorem isotopy_code_finrank {H F : Type*} [AddCommGroup H] [Field F]
    [Fintype G] [DecidableEq G] [Fintype H] [DecidableEq H]
    (L : G → G → G) (L₀ : H → H → H) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = L₀ (f u) (g v)) :
    Module.finrank F (LinearMap.ker (lineMatrix F L).transpose.mulVecLin)
      = Module.finrank F (LinearMap.ker (lineMatrix F L₀).transpose.mulVecLin) := by
  have a1 := code_finrank (F := F) L
  have a2 := code_finrank (F := F) L₀
  have a3 := isotopy_range_finrank (F := F) L L₀ f g h hiso
  have hc : Fintype.card G = Fintype.card H := Fintype.card_congr f
  rw [hc] at a1
  linarith

omit [AddCommGroup G] in
/-- **Every Latin square is isotopic to a loop.** -/
theorem exists_loop_isotope (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e0 : G) :
    ∃ (α β : G ≃ G) (ε : G),
      (∀ u, L (α u) (β ε) = u) ∧ (∀ v, L (α ε) (β v) = v) := by
  obtain ⟨R, hR⟩ : ∃ R : G ≃ G, ∀ u, R u = L u e0 :=
    ⟨Equiv.ofBijective _ (hcol e0), fun _ => rfl⟩
  obtain ⟨Lf, hLf⟩ : ∃ Lf : G ≃ G, ∀ v, Lf v = L e0 v :=
    ⟨Equiv.ofBijective _ (hrow e0), fun _ => rfl⟩
  have hβ : Lf.symm (L e0 e0) = e0 := by
    rw [← hLf e0]
    exact Lf.symm_apply_apply e0
  have hα : R.symm (L e0 e0) = e0 := by
    rw [← hR e0]
    exact R.symm_apply_apply e0
  refine ⟨R.symm, Lf.symm, L e0 e0, fun u => ?_, fun v => ?_⟩
  · rw [hβ, ← hR]
    exact R.apply_symm_apply u
  · rw [hα, ← hLf]
    exact Lf.apply_symm_apply v

/-- **Corollary 4.6 (the inequality) for every Latin square of order `2^m`:**
`dim C_L ≤ q² - 3q + 2 + m`. -/
theorem latin_code_dim_le [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (m : ℕ) (hq : Fintype.card G = 2 ^ m) :
    Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
        + 3 * Fintype.card G
      ≤ Fintype.card G * Fintype.card G + m + 2 := by
  have hne : Nonempty G := Fintype.card_pos_iff.mp (by
    rw [hq]
    exact pow_pos (by norm_num) m)
  obtain ⟨e0⟩ := hne
  obtain ⟨α, β, ε, h1, h2⟩ := exists_loop_isotope L hrow hcol e0
  have hrow' : ∀ u, Function.Bijective (fun v => L (α u) (β v)) :=
    fun u => (hrow (α u)).comp β.bijective
  have a := loop_code_dim_le (fun u v => L (α u) (β v)) hrow' ε h1 h2 m hq
  have hiso : Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2)
          (fun u v => L (α u) (β v))).transpose.mulVecLin)
      = Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin) :=
    isotopy_code_finrank (fun u v => L (α u) (β v)) L α β (Equiv.refl G)
      (fun _ _ => rfl)
  linarith

/-- **Corollary 4.6 for every Latin square of order `q = 2^m`:**
`dim C_L = q² - 3q + 2 + m` (written as `dim C_L + 3q = q² + m + 2`) if and
only if `L` is isotopic to the addition table of `F_2^m`. -/
theorem latin_cor46 [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (m : ℕ) (hq : Fintype.card G = 2 ^ m) :
    (Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin)
        + 3 * Fintype.card G
      = Fintype.card G * Fintype.card G + m + 2)
    ↔ ∃ f g h : G ≃ (Fin m → ZMod 2), ∀ u v, h (L u v) = f u + g v := by
  constructor
  · intro heq
    have hne : Nonempty G := Fintype.card_pos_iff.mp (by
      rw [hq]
      exact pow_pos (by norm_num) m)
    obtain ⟨e0⟩ := hne
    obtain ⟨α, β, ε, h1, h2⟩ := exists_loop_isotope L hrow hcol e0
    have hiso : Module.finrank (ZMod 2)
          (LinearMap.ker (lineMatrix (ZMod 2)
            (fun u v => L (α u) (β v))).transpose.mulVecLin)
        = Module.finrank (ZMod 2)
          (LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin) :=
      isotopy_code_finrank (fun u v => L (α u) (β v)) L α β (Equiv.refl G)
        (fun _ _ => rfl)
    have heq' : Module.finrank (ZMod 2)
          (LinearMap.ker (lineMatrix (ZMod 2)
            (fun u v => L (α u) (β v))).transpose.mulVecLin)
          + 3 * Fintype.card G
        = Fintype.card G * Fintype.card G + m + 2 := by
      rw [hiso]
      exact heq
    obtain ⟨Φ, hΦ, hadd⟩ :=
      (cor46_equality (fun u v => L (α u) (β v)) ε h1 h2 m hq).mp heq'
    refine ⟨α.symm.trans (Equiv.ofBijective Φ hΦ), β.symm.trans (Equiv.ofBijective Φ hΦ),
      Equiv.ofBijective Φ hΦ, fun u v => ?_⟩
    have t : Φ (L (α (α.symm u)) (β (β.symm v))) = Φ (α.symm u) + Φ (β.symm v) :=
      hadd (α.symm u) (β.symm v)
    rw [α.apply_symm_apply, β.apply_symm_apply] at t
    exact t
  · rintro ⟨f, g, h, hiso⟩
    have a := isotopy_code_finrank (F := ZMod 2) L
      (fun u v : Fin m → ZMod 2 => u + v) f g h hiso
    have b := rcd_code_finrank m
    have hc : Fintype.card G = Fintype.card (Fin m → ZMod 2) := Fintype.card_congr f
    rw [← hc] at b
    linarith

/-! ## Proposition 4.17 in terms of isotopy

Call `(E)` the property of the equality case of Proposition 4.17: every pair
of distinct rows `u ≠ u'` and every column `v` lie in an intercalate, i.e.
there is `v'` with `L(u, v') = L(u', v)` and `L(u, v) = L(u', v')`.  By
`every_triple_of_card` this is what `I(L) = q²(q - 1)/4` means.

`(E)` is invariant under permutations of the rows and columns
(`every_triple_isotope`), so it passes to the loop isotope of
`exists_loop_isotope`, which is then an elementary abelian `2`-group by
`prop417_equality`.  A finite elementary abelian `2`-group is an `F_2`-vector
space, hence isomorphic to `F_2^m` (`elementary_abelian_iso`).  Therefore a
Latin square with `(E)` is isotopic to the addition table of `F_2^m`
(`prop417_isotopic`).  Conversely a square isotopic to the addition table of a
group of exponent `2` has `(E)` (`intercalate_property_of_isotopy`).  Together
(`prop417_iff`): `(E)` holds if and only if `L` is isotopic to the addition
table of `F_2^m` for some `m`, which is the case of equality of
Proposition 4.17 as stated in the paper. -/

omit [AddCommGroup G] in
/-- Property `(E)` is invariant under permutations of the rows and columns. -/
theorem every_triple_isotope (L : G → G → G) (α β : G ≃ G)
    (H : ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v') :
    ∀ u u' v, u ≠ u' →
      ∃ v', L (α u) (β v') = L (α u') (β v) ∧ L (α u) (β v) = L (α u') (β v') := by
  intro u u' v hne
  obtain ⟨w, h1, h2⟩ := H (α u) (α u') (β v) (fun h => hne (α.injective h))
  refine ⟨β.symm w, ?_, ?_⟩
  · rw [β.apply_symm_apply]
    exact h1
  · rw [β.apply_symm_apply]
    exact h2

omit [AddCommGroup G] in
/-- A square isotopic to the addition table of a group of exponent `2` has
property `(E)` (even for `u = u'`). -/
theorem intercalate_property_of_isotopy {H : Type*} [AddCommGroup H]
    (hH : ∀ x : H, x + x = 0) (L : G → G → G) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = f u + g v) (u u' v : G) :
    ∃ v', L u v' = L u' v ∧ L u v = L u' v' := by
  refine ⟨g.symm (g v + f u + f u'), h.injective ?_, h.injective ?_⟩
  · rw [hiso, hiso, g.apply_symm_apply,
      show f u + (g v + f u + f u') = f u' + g v + (f u + f u) by abel, hH (f u),
      add_zero]
  · rw [hiso, hiso, g.apply_symm_apply,
      show f u' + (g v + f u + f u') = f u + g v + (f u' + f u') by abel, hH (f u'),
      add_zero]

omit [AddCommGroup G] in
/-- **A finite elementary abelian `2`-group is isomorphic to `F_2^m`.** -/
theorem elementary_abelian_iso [Finite G] (L : G → G → G) (e : G)
    (hLe : ∀ u, L u e = u) (hassoc : ∀ u w v, L u (L w v) = L (L u w) v)
    (hcomm : ∀ u w, L u w = L w u) (hsq : ∀ u, L u u = e) :
    ∃ (m : ℕ) (Φ : G → (Fin m → ZMod 2)), Function.Bijective Φ ∧
      ∀ u v, Φ (L u v) = Φ u + Φ v := by
  let _ : Add G := ⟨L⟩
  let _ : Zero G := ⟨e⟩
  let _ : Neg G := ⟨id⟩
  let grp : AddCommGroup G :=
    { add := L
      zero := e
      neg := id
      add_assoc := fun u w v => (hassoc u w v).symm
      zero_add := fun v => (hcomm e v).trans (hLe v)
      add_zero := hLe
      add_comm := hcomm
      neg_add_cancel := hsq
      nsmul := nsmulRec
      zsmul := zsmulRec }
  let mod : Module (ZMod 2) G := AddCommGroup.zmodModule (n := 2) (fun x => by
    rw [two_nsmul]
    exact hsq x)
  have b := Module.finBasis (ZMod 2) G
  exact ⟨Module.finrank (ZMod 2) G, fun u => b.equivFun u, b.equivFun.bijective,
    fun u v => b.equivFun.map_add u v⟩

omit [AddCommGroup G] in
/-- **Proposition 4.17, the case of equality:** a Latin square in which every
pair of distinct rows and every column lie in an intercalate is isotopic to
the addition table of `F_2^m`. -/
theorem prop417_isotopic [Finite G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e0 : G)
    (H : ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v') :
    ∃ (m : ℕ) (f g h : G ≃ (Fin m → ZMod 2)), ∀ u v, h (L u v) = f u + g v := by
  obtain ⟨α, β, ε, h1, h2⟩ := exists_loop_isotope L hrow hcol e0
  have H' := every_triple_isotope L α β H
  obtain ⟨hassoc, hcomm, hsq⟩ :=
    prop417_equality (fun u v => L (α u) (β v)) ε h1 h2 H'
  obtain ⟨m, Φ, hΦ, hadd⟩ :=
    elementary_abelian_iso (fun u v => L (α u) (β v)) ε h1 hassoc hcomm hsq
  refine ⟨m, α.symm.trans (Equiv.ofBijective Φ hΦ),
    β.symm.trans (Equiv.ofBijective Φ hΦ), Equiv.ofBijective Φ hΦ, fun u v => ?_⟩
  have t : Φ (L (α (α.symm u)) (β (β.symm v))) = Φ (α.symm u) + Φ (β.symm v) :=
    hadd (α.symm u) (β.symm v)
  rw [α.apply_symm_apply, β.apply_symm_apply] at t
  exact t

omit [AddCommGroup G] in
/-- **Proposition 4.17, the case of equality, both directions.**  In a Latin
square every pair of distinct rows and every column lie in an intercalate if
and only if the square is isotopic to the addition table of some `F_2^m`. -/
theorem prop417_iff [Finite G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e0 : G) :
    (∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v')
      ↔ ∃ (m : ℕ) (f g h : G ≃ (Fin m → ZMod 2)), ∀ u v, h (L u v) = f u + g v := by
  constructor
  · intro H
    exact prop417_isotopic L hrow hcol e0 H
  · rintro ⟨m, f, g, h, hiso⟩ u u' v _
    exact intercalate_property_of_isotopy (pi_add_self m) L f g h hiso u u' v

omit [AddCommGroup G] in
/-- **Proposition 4.17 with the number of intercalates:** a Latin square of
order `q` with `4 I(L) = (q² - q) q`, i.e. `I(L) = q²(q - 1)/4`, is isotopic to
the addition table of `F_2^m`. -/
theorem prop417_card_isotopic [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e0 : G)
    (hcard : (orderedIntercalates L).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G) :
    ∃ (m : ℕ) (f g h : G ≃ (Fin m → ZMod 2)), ∀ u v, h (L u v) = f u + g v :=
  prop417_isotopic L hrow hcol e0 (every_triple_of_card L hrow hcard)

/-! ## Proposition 4.17: the number of intercalates, both directions

If every pair of distinct rows and every column lie in an intercalate
(property `(E)`), the injection `(u, u', v, v') ↦ (u, u', v)` from the ordered
intercalates to the triples with `u ≠ u'` is onto (the fourth entry `v'` is
different from `v` because the columns are injective), so
`4 I(L) = (q² - q) q` (`card_of_every_triple`).  With `every_triple_of_card`
and `prop417_iff` this gives Proposition 4.17 with the number of intercalates
(`prop417_card_iff`): `I(L) = q²(q - 1)/4` if and only if `L` is isotopic to
the addition table of `F_2^m`.  In particular the dyadic table attains the
bound (`dyadic_intercalates_card`, Corollary 4.16).

Finally the words of weight `4` of `C_L` are exactly the indicator functions
of the intercalates (`weight_four_iff`, Theorem 4.15 as one statement). -/

omit [AddCommGroup G] in
/-- **Proposition 4.17 (converse counting step).**  If every pair of distinct
rows and every column lie in an intercalate, then `4 I(L) = (q² - q) q`. -/
theorem card_of_every_triple [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (H : ∀ u u' v, u ≠ u' → ∃ v', L u v' = L u' v ∧ L u v = L u' v') :
    (orderedIntercalates L).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G := by
  have hmap : ∀ t ∈ orderedIntercalates L,
      ((t.1, t.2.1), t.2.2.1)
        ∈ ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) := by
    intro t ht
    have h := (Finset.mem_filter.mp ht).2
    exact Finset.mem_product.mpr
      ⟨Finset.mem_offDiag.mpr ⟨Finset.mem_univ _, Finset.mem_univ _, h.1⟩,
        Finset.mem_univ _⟩
  have hinj : Set.InjOn (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      (orderedIntercalates L) := by
    intro t ht t' ht' heq
    have h := (Finset.mem_filter.mp (Finset.mem_coe.mp ht)).2
    have h' := (Finset.mem_filter.mp (Finset.mem_coe.mp ht')).2
    have e1 : t.1 = t'.1 := congrArg (fun p : (G × G) × G => p.1.1) heq
    have e2 : t.2.1 = t'.2.1 := congrArg (fun p : (G × G) × G => p.1.2) heq
    have e3 : t.2.2.1 = t'.2.2.1 := congrArg (fun p : (G × G) × G => p.2) heq
    have e4 : t.2.2.2 = t'.2.2.2 := by
      apply intercalate_unique_column L hrow t.1 t.2.1 t.2.2.1 t.2.2.2 t'.2.2.2
        h.2.2.2
      rw [e1, e2, e3]
      exact h'.2.2.2
    exact Prod.ext e1 (Prod.ext e2 (Prod.ext e3 e4))
  have himg : ((orderedIntercalates L).image
      (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))).card
      = (orderedIntercalates L).card := Finset.card_image_of_injOn hinj
  have hsub : (orderedIntercalates L).image (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      ⊆ ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) := by
    intro p hp
    obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hp
    exact hmap t ht
  have hsup : ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G))
      ⊆ (orderedIntercalates L).image
        (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1)) := by
    rintro ⟨⟨u, u'⟩, v⟩ hp
    have hne : u ≠ u' := (Finset.mem_offDiag.mp (Finset.mem_product.mp hp).1).2.2
    obtain ⟨v', h1, h2⟩ := H u u' v hne
    have hv : v ≠ v' := by
      intro hvv
      rw [← hvv] at h2
      have h2' : (fun a => L a v) u = (fun a => L a v) u' := h2
      exact hne ((hcol v).1 h2')
    exact Finset.mem_image.mpr ⟨(u, u', v, v'),
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, hne, hv, h2, h1⟩, rfl⟩
  have himage : (orderedIntercalates L).image
      (fun t : G × G × G × G => ((t.1, t.2.1), t.2.2.1))
      = ((Finset.univ : Finset G).offDiag ×ˢ (Finset.univ : Finset G)) :=
    Finset.Subset.antisymm hsub hsup
  rw [← himg, himage, Finset.card_product, Finset.offDiag_card, Finset.card_univ]

omit [AddCommGroup G] in
/-- **Proposition 4.17 with the number of intercalates, both directions:**
`4 I(L) = (q² - q) q`, i.e. `I(L) = q²(q - 1)/4`, if and only if `L` is isotopic
to the addition table of some `F_2^m`. -/
theorem prop417_card_iff [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e0 : G) :
    (orderedIntercalates L).card
        = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G
      ↔ ∃ (m : ℕ) (f g h : G ≃ (Fin m → ZMod 2)), ∀ u v, h (L u v) = f u + g v := by
  constructor
  · intro hcard
    exact prop417_card_isotopic L hrow hcol e0 hcard
  · intro hiso
    exact card_of_every_triple L hrow hcol ((prop417_iff L hrow hcol e0).mpr hiso)

/-- **Corollary 4.16: the dyadic table attains the bound,**
`4 I(L) = (q² - q) q`. -/
theorem dyadic_intercalates_card [Fintype G] [DecidableEq G] (hG : ∀ x : G, x + x = 0) :
    (orderedIntercalates (fun u v : G => u + v)).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G :=
  card_of_every_triple (fun u v : G => u + v) (fun u => dyadic_row_bijective u)
    (fun v => dyadic_col_bijective v) (fun u u' v _ => dyadic_every_triple hG u u' v)

omit [AddCommGroup G] in
/-- **Theorem 4.15 as one statement:** the words of weight `4` of `C_L` are
exactly the indicator functions of the intercalates. -/
theorem weight_four_iff [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (x : G × G → ZMod 2) :
    (x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin ∧
        ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) = 4)
      ↔ ∃ t ∈ orderedIntercalates L,
          x = intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2 := by
  constructor
  · rintro ⟨hx, hw⟩
    have hex : ∃ u v, x (u, v) ≠ 0 := by
      by_contra hall
      push Not at hall
      have h0 : ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) = 0 :=
        Finset.sum_eq_zero (fun u _ => Finset.sum_eq_zero (fun v _ => by
          simp [hall u v]))
      rw [h0] at hw
      norm_num at hw
    obtain ⟨u, v, huv⟩ := hex
    obtain ⟨u', v', hu', hv', e1, e2, hxe⟩ :=
      code_weight_four_eq L hrow hcol x hx u v huv hw.le
    exact ⟨(u, u', v, v'),
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu'.symm, hv'.symm, e1, e2⟩, hxe⟩
  · rintro ⟨t, ht, rfl⟩
    have h := (Finset.mem_filter.mp ht).2
    exact ⟨intercalate_mem_code L t.1 t.2.1 t.2.2.1 t.2.2.2 h.2.2.1 h.2.2.2,
      intercalateWord_weight t.1 t.2.1 t.2.2.1 t.2.2.2 h.1.symm h.2.1.symm⟩

/-! ## Theorem 4.15: `A_4(C_L) = I(L)`

By `weight_four_iff` the words of weight `4` of `C_L` are the words
`intercalateWord t` for the ordered intercalates `t = (u, u', v, v')`.  Every
such word comes from exactly four ordered intercalates
(`intercalate_fibre_card`): `t ↦ (u, v)` is a bijection from the ordered
intercalates with a given word onto the four cells of its support, because the
word determines the pair of rows and the pair of columns
(`intercalateWord_ne_zero_iff`) and is unchanged when the two rows or the two
columns are exchanged.  Hence

  `4 A_4(C_L) = |orderedIntercalates L| = 4 I(L)`   (`weight_four_card`),

and for the dyadic table `4 A_4 = (q² - q) q`, i.e. `A_4 = q²(q - 1)/4`
(`dyadic_weight_four_card`, Corollary 4.16). -/

omit [AddCommGroup G] in
/-- The support of the indicator function of a rectangle. -/
theorem intercalateWord_ne_zero_iff [DecidableEq G] (u u' v v' : G)
    (hu' : u' ≠ u) (hv' : v' ≠ v) (r c : G) :
    intercalateWord u u' v v' (r, c) ≠ 0 ↔ (r = u ∨ r = u') ∧ (c = v ∨ c = v') := by
  change ((if r = u then (1 : ZMod 2) else 0) + (if r = u' then 1 else 0))
      * ((if c = v then 1 else 0) + (if c = v' then 1 else 0)) ≠ 0 ↔ _
  rw [pair_ind (R := ZMod 2) r u u' hu', pair_ind (R := ZMod 2) c v v' hv']
  by_cases c1 : (r = u ∨ r = u')
  · by_cases c2 : (c = v ∨ c = v')
    · simp [c1, c2]
    · simp [c1, c2]
  · simp [c1]

omit [AddCommGroup G] in
/-- Exchanging the two rows does not change the word. -/
theorem intercalateWord_swap_rows [DecidableEq G] (u u' v v' : G) :
    intercalateWord u' u v v' = intercalateWord u u' v v' := by
  funext p
  change ((if p.1 = u' then (1 : ZMod 2) else 0) + (if p.1 = u then 1 else 0))
      * ((if p.2 = v then 1 else 0) + (if p.2 = v' then 1 else 0))
    = ((if p.1 = u then (1 : ZMod 2) else 0) + (if p.1 = u' then 1 else 0))
      * ((if p.2 = v then 1 else 0) + (if p.2 = v' then 1 else 0))
  ring

omit [AddCommGroup G] in
/-- Exchanging the two columns does not change the word. -/
theorem intercalateWord_swap_cols [DecidableEq G] (u u' v v' : G) :
    intercalateWord u u' v' v = intercalateWord u u' v v' := by
  funext p
  change ((if p.1 = u then (1 : ZMod 2) else 0) + (if p.1 = u' then 1 else 0))
      * ((if p.2 = v' then 1 else 0) + (if p.2 = v then 1 else 0))
    = ((if p.1 = u then (1 : ZMod 2) else 0) + (if p.1 = u' then 1 else 0))
      * ((if p.2 = v then 1 else 0) + (if p.2 = v' then 1 else 0))
  ring

omit [AddCommGroup G] in
/-- The support of the indicator function of a rectangle has four cells. -/
theorem intercalateWord_support_card [Fintype G] [DecidableEq G] (u u' v v' : G)
    (hu' : u' ≠ u) (hv' : v' ≠ v) :
    (Finset.univ.filter (fun q : G × G => intercalateWord u u' v v' q ≠ 0)).card = 4 := by
  have h := intercalateWord_weight u u' v v' hu' hv'
  rw [weight_eq_card] at h
  exact_mod_cast h

omit [AddCommGroup G] in
/-- **Every word of weight `4` comes from exactly four ordered intercalates.** -/
theorem intercalate_fibre_card [Fintype G] [DecidableEq G] (L : G → G → G)
    (u u' v v' : G) (h0 : (u, u', v, v') ∈ orderedIntercalates L) :
    ((orderedIntercalates L).filter (fun t : G × G × G × G =>
      intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2 = intercalateWord u u' v v')).card
      = 4 := by
  have k0 : u ≠ u' ∧ v ≠ v' ∧ L u v = L u' v' ∧ L u v' = L u' v :=
    (Finset.mem_filter.mp h0).2
  rw [← intercalateWord_support_card u u' v v' k0.1.symm k0.2.1.symm]
  refine Finset.card_bij (fun t _ => (t.1, t.2.2.1)) ?_ ?_ ?_
  · intro t ht
    obtain ⟨hS, hW⟩ := Finset.mem_filter.mp ht
    have h := (Finset.mem_filter.mp hS).2
    have hW' : intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2 = intercalateWord u u' v v' := hW
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
    rw [← hW']
    exact (intercalateWord_ne_zero_iff t.1 t.2.1 t.2.2.1 t.2.2.2 h.1.symm h.2.1.symm
      t.1 t.2.2.1).mpr ⟨Or.inl rfl, Or.inl rfl⟩
  · intro t ht t' ht' heq
    obtain ⟨hS, hW⟩ := Finset.mem_filter.mp ht
    obtain ⟨hS', hW'⟩ := Finset.mem_filter.mp ht'
    have h := (Finset.mem_filter.mp hS).2
    have h' := (Finset.mem_filter.mp hS').2
    have e1 : t.1 = t'.1 := (Prod.mk.inj heq).1
    have e3 : t.2.2.1 = t'.2.2.1 := (Prod.mk.inj heq).2
    have hWW : intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2
        = intercalateWord t'.1 t'.2.1 t'.2.2.1 t'.2.2.2 := hW.trans hW'.symm
    have e2 : t.2.1 = t'.2.1 := by
      have n1 : intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2 (t.2.1, t.2.2.1) ≠ 0 :=
        (intercalateWord_ne_zero_iff t.1 t.2.1 t.2.2.1 t.2.2.2 h.1.symm h.2.1.symm
          t.2.1 t.2.2.1).mpr ⟨Or.inr rfl, Or.inl rfl⟩
      rw [hWW] at n1
      have n2 := (intercalateWord_ne_zero_iff t'.1 t'.2.1 t'.2.2.1 t'.2.2.2 h'.1.symm
        h'.2.1.symm t.2.1 t.2.2.1).mp n1
      rcases n2.1 with a | a
      · exact absurd (a.trans e1.symm).symm h.1
      · exact a
    have e4 : t.2.2.2 = t'.2.2.2 := by
      have n1 : intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2 (t.1, t.2.2.2) ≠ 0 :=
        (intercalateWord_ne_zero_iff t.1 t.2.1 t.2.2.1 t.2.2.2 h.1.symm h.2.1.symm
          t.1 t.2.2.2).mpr ⟨Or.inl rfl, Or.inr rfl⟩
      rw [hWW] at n1
      have n2 := (intercalateWord_ne_zero_iff t'.1 t'.2.1 t'.2.2.1 t'.2.2.2 h'.1.symm
        h'.2.1.symm t.1 t.2.2.2).mp n1
      rcases n2.2 with a | a
      · exact absurd (a.trans e3.symm).symm h.2.1
      · exact a
    exact Prod.ext e1 (Prod.ext e2 (Prod.ext e3 e4))
  · rintro ⟨r, c⟩ hb
    have hb' : intercalateWord u u' v v' (r, c) ≠ 0 := (Finset.mem_filter.mp hb).2
    obtain ⟨hr, hc⟩ :=
      (intercalateWord_ne_zero_iff u u' v v' k0.1.symm k0.2.1.symm r c).mp hb'
    rcases hr with hr | hr <;> rcases hc with hc | hc
    · exact ⟨(u, u', v, v'),
        Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, k0⟩, rfl⟩,
        (Prod.ext hr hc : (r, c) = (u, v)).symm⟩
    · exact ⟨(u, u', v', v),
        Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          k0.1, k0.2.1.symm, k0.2.2.2, k0.2.2.1⟩, intercalateWord_swap_cols u u' v v'⟩,
        (Prod.ext hr hc : (r, c) = (u, v')).symm⟩
    · exact ⟨(u', u, v, v'),
        Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          k0.1.symm, k0.2.1, k0.2.2.2.symm, k0.2.2.1.symm⟩,
          intercalateWord_swap_rows u u' v v'⟩,
        (Prod.ext hr hc : (r, c) = (u', v)).symm⟩
    · exact ⟨(u', u, v', v),
        Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          k0.1.symm, k0.2.1.symm, k0.2.2.1.symm, k0.2.2.2.symm⟩,
          (intercalateWord_swap_rows u u' v' v).trans
            (intercalateWord_swap_cols u u' v v')⟩,
        (Prod.ext hr hc : (r, c) = (u', v')).symm⟩

omit [AddCommGroup G] in
/-- **Theorem 4.15: `A_4(C_L) = I(L)`**, in the form
`4 A_4(C_L) = |orderedIntercalates L|`: the number of distinct words
`intercalateWord t` (the words of weight `4` of `C_L`, by `weight_four_iff`),
times four, is the number of ordered intercalates. -/
theorem weight_four_card [Fintype G] [DecidableEq G] (L : G → G → G) :
    4 * ((orderedIntercalates L).image
      (fun t : G × G × G × G => intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2)).card
      = (orderedIntercalates L).card := by
  have hf := Finset.card_eq_sum_card_fiberwise
    (f :=
      (fun t : G × G × G × G => intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2))
    (s := orderedIntercalates L)
    (t := (orderedIntercalates L).image
      (fun t : G × G × G × G => intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2))
    (fun t ht => Finset.mem_image_of_mem _ ht)
  have hf' : (orderedIntercalates L).card
      = ∑ _x ∈ (orderedIntercalates L).image
      (fun t : G × G × G × G => intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2), 4 :=
    hf.trans (Finset.sum_congr rfl (fun x hx => by
      obtain ⟨t0, ht0, rfl⟩ := Finset.mem_image.mp hx
      exact intercalate_fibre_card L t0.1 t0.2.1 t0.2.2.1 t0.2.2.2 ht0))
  rw [hf', Finset.sum_const, smul_eq_mul, mul_comm]

/-- **Corollary 4.16: `A_4(C_RCD) = q²(q - 1)/4`** for the addition table of a
group of exponent `2`, in the form `4 A_4 = (q² - q) q`. -/
theorem dyadic_weight_four_card [Fintype G] [DecidableEq G] (hG : ∀ x : G, x + x = 0) :
    4 * ((orderedIntercalates (fun u v : G => u + v)).image
      (fun t : G × G × G × G => intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2)).card
      = (Fintype.card G * Fintype.card G - Fintype.card G) * Fintype.card G := by
  rw [weight_four_card (fun u v : G => u + v)]
  exact dyadic_intercalates_card hG

/-! ## Theorem 4.34 in terms of `h(L)`, and `dim H_2`

Theorem 4.34 was proved in the forms "there is a nonzero homomorphism" /
"there is none".  With `h(L) = dim Hom(G, F_2)` (`loopHom`) it reads, for a
loop of even order `q`:

* `q ≡ 0 (mod 4)`: `dim Hull = dim H_2 + 1` (`hull_finrank_H2_mod_four`);
* `q ≡ 2 (mod 4)`: `h(L) ≤ 1` because `2^{h(L)}` divides `q`
  (`loopHom_finrank_le_one`), and `dim Hull + h(L) = dim H_2 + 1`
  (`thm434_mod_four_two`): the two codes coincide exactly when `h(L) = 1`.

Together with `dim Hull = 3q - 4 - h(L)` (`loop_hull_dim`) this determines
`dim H_2`: it is `3q - 5 - h(L)` for `q ≡ 0 (mod 4)` (`H2_dim_mod_four`) and
`3q - 5` for `q ≡ 2 (mod 4)`, whatever `h(L)` is (`H2_dim_mod_four_two`).  The
codimension of `H_2` in `C_L^⊥` is `3` in the first case and `3 - h(L)` in the
second (`codim_H2_mod_four`, `codim_H2_mod_four_two`). -/

omit [AddCommGroup G] in
/-- For a loop of order `q ≡ 2 (mod 4)`, `h(L) ≤ 1`. -/
theorem loopHom_finrank_le_one [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u)) (e : G) (hee : L e e = e)
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    Module.finrank (ZMod 2) (loopHom L) ≤ 1 := by
  have hd := loopHom_pow_dvd L hrow e hee
  by_contra hlt
  push Not at hlt
  have h4 : 2 ^ 2 ∣ Fintype.card G :=
    (pow_dvd_pow 2 (Nat.succ_le_of_lt hlt)).trans hd
  obtain ⟨c, hc⟩ := h4
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34 for `q ≡ 2 (mod 4)`:** `dim Hull_2 - dim H_2 = 1 - h(L)`,
written as `dim Hull_2 + h(L) = dim H_2 + 1`. -/
theorem thm434_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
        + Module.finrank (ZMod 2) (loopHom L)
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 1 := by
  have hkz : (Fintype.card G : ℤ) = 4 * (k : ℤ) + 2 := by exact_mod_cast hk
  have hle := loopHom_finrank_le_one L hrow e (hLe e) k hk
  by_cases h0 : Module.finrank (ZMod 2) (loopHom L) = 0
  · have hbot : loopHom L = ⊥ := Submodule.finrank_eq_zero.mp h0
    have hno : ∀ φ : G → ZMod 2, (∀ u v, φ (L u v) = φ u + φ v) → ∀ u, φ u = 0 := by
      intro φ hφ u
      have hm : φ ∈ loopHom L := (mem_loopHom L φ).mpr hφ
      rw [hbot] at hm
      have hz : φ = 0 := (Submodule.mem_bot (ZMod 2)).mp hm
      exact congrFun hz u
    have a := thm434_no_hom L hrow hcol e hLe heL (k : ℤ) hkz hno
    omega
  · have hne : loopHom L ≠ ⊥ := fun hb => h0 (Submodule.finrank_eq_zero.mpr hb)
    obtain ⟨φ, hφm, hφ0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
    obtain ⟨u, hu⟩ := Function.ne_iff.mp hφ0
    have a := thm434_hom L hrow hcol e hLe heL (k : ℤ) hkz φ
      ((mem_loopHom L φ).mp hφm) u hu
    rw [a]
    omega

omit [AddCommGroup G] in
/-- **`dim H_2 = 3q - 5 - h(L)` for a loop of order `q ≡ 0 (mod 4)`.** -/
theorem H2_dim_mod_four [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (k : ℕ) (hk : Fintype.card G = 4 * k) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
        + Module.finrank (ZMod 2) (loopHom L) + 5
      = 3 * Fintype.card G := by
  have a := loop_hull_dim L hrow hcol e hLe heL (2 * k) (by omega)
  have b := hull_finrank_H2_mod_four L hrow (k : ℤ) (by exact_mod_cast hk) e
  omega

omit [AddCommGroup G] in
/-- **`dim H_2 = 3q - 5` for a loop of order `q ≡ 2 (mod 4)`.** -/
theorem H2_dim_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 5
      = 3 * Fintype.card G := by
  have a := loop_hull_dim L hrow hcol e hLe heL (2 * k + 1) (by omega)
  have b := thm434_mod_four_two L hrow hcol e hLe heL k hk
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34:** `dim C_L^⊥ - dim H_2 = 3` for `q ≡ 0 (mod 4)`. -/
theorem codim_H2_mod_four [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (k : ℕ) (hk : Fintype.card G = 4 * k) :
    Module.finrank (ZMod 2) (LinearMap.range (wordMap (ZMod 2) L))
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 3 := by
  have a := hull_finrank two_eq_zero_zmod2 L hrow hcol (2 * k) (by omega) e
  have b := hull_finrank_H2_mod_four L hrow (k : ℤ) (by exact_mod_cast hk) e
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34:** `dim C_L^⊥ - dim H_2 = 3 - h(L)` for `q ≡ 2 (mod 4)`,
i.e. `2` if `h(L) = 1` and `3` if `h(L) = 0`. -/
theorem codim_H2_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (e : G)
    (hLe : ∀ u, L u e = u) (heL : ∀ v, L e v = v)
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    Module.finrank (ZMod 2) (LinearMap.range (wordMap (ZMod 2) L))
        + Module.finrank (ZMod 2) (loopHom L)
      = Module.finrank (ZMod 2)
          ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 3 := by
  have a := hull_finrank two_eq_zero_zmod2 L hrow hcol (2 * k + 1) (by omega) e
  have b := thm434_mod_four_two L hrow hcol e hLe heL k hk
  omega

/-! ## `H_2` is an isotopy invariant; `dim H_2` for every Latin square of order `q ≡ 2 (mod 4)`

If `h(L(u, v)) = L₀(f(u), g(v))`, the map `w ↦ w ∘ (f × g)` sends
`H_2(L₀)` onto `H_2(L)`: it sends the word of `(A, B, C)` to the word of
`(A ∘ f, B ∘ g, C ∘ h)`, and the three coefficient sums are unchanged
(`isotopy_H2_eq`, `isotopy_H2_finrank`).  With the loop isotope of
`exists_loop_isotope`, `H2_dim_mod_four_two` holds for every Latin square of
order `q ≡ 2 (mod 4)`: `dim H_2 = 3q - 5` (`latin_H2_dim_mod_four_two`).
Consequently, for such a square, `Hull_2 = H_2` if and only if
`rank_2 N_3(L) = 3q - 3` (`latin_hull_eq_H2_iff`), i.e. `h(L) = 1`; this is
Theorem 4.34 for an arbitrary Latin square.  (For `q ≡ 0 (mod 4)` the statement
`dim Hull_2 = dim H_2 + 1` of `hull_finrank_H2_mod_four` already holds for every
Latin square.) -/

omit [AddCommGroup G] in
/-- **Isotopic squares have equivalent codes `H_2`.** -/
theorem isotopy_H2_eq {H F : Type*} [Field F] [Fintype G] [Fintype H]
    (L : G → G → G) (L₀ : H → H → H) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = L₀ (f u) (g v)) :
    (LinearMap.ker (sumMap (G := G) F)).map (wordMap F L)
      = ((LinearMap.ker (sumMap (G := H) F)).map (wordMap F L₀)).map
          (pullMap F (fun p : G × G => (f p.1, g p.2))) := by
  apply le_antisymm
  · intro w hw
    obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
    have hx0 : sumMap (G := G) F x = 0 := LinearMap.mem_ker.mp hx
    have s1 : ∑ u, x.1 u = 0 := congrArg Prod.fst hx0
    have s2 : ∑ v, x.2.1 v = 0 := congrArg (fun z => z.2.1) hx0
    have s3 : ∑ t, x.2.2 t = 0 := congrArg (fun z => z.2.2) hx0
    have t1 : ∑ a, x.1 (f.symm a) = 0 := (Equiv.sum_comp f.symm x.1).trans s1
    have t2 : ∑ b, x.2.1 (g.symm b) = 0 := (Equiv.sum_comp g.symm x.2.1).trans s2
    have t3 : ∑ c, x.2.2 (h.symm c) = 0 := (Equiv.sum_comp h.symm x.2.2).trans s3
    refine Submodule.mem_map.mpr ⟨wordMap F L₀ (fun a => x.1 (f.symm a),
      fun b => x.2.1 (g.symm b), fun c => x.2.2 (h.symm c)),
      Submodule.mem_map.mpr ⟨(fun a => x.1 (f.symm a), fun b => x.2.1 (g.symm b),
        fun c => x.2.2 (h.symm c)), LinearMap.mem_ker.mpr ?_, rfl⟩,
      funext (fun p => ?_)⟩
    · exact Prod.ext t1 (Prod.ext t2 t3)
    · change x.1 (f.symm (f p.1)) + x.2.1 (g.symm (g p.2))
          + x.2.2 (h.symm (L₀ (f p.1) (g p.2)))
        = x.1 p.1 + x.2.1 p.2 + x.2.2 (L p.1 p.2)
      rw [← hiso p.1 p.2, f.symm_apply_apply, g.symm_apply_apply, h.symm_apply_apply]
  · intro w hw
    obtain ⟨w0, hw0, rfl⟩ := Submodule.mem_map.mp hw
    obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw0
    have hx0 : sumMap (G := H) F x = 0 := LinearMap.mem_ker.mp hx
    have s1 : ∑ u, x.1 u = 0 := congrArg Prod.fst hx0
    have s2 : ∑ v, x.2.1 v = 0 := congrArg (fun z => z.2.1) hx0
    have s3 : ∑ t, x.2.2 t = 0 := congrArg (fun z => z.2.2) hx0
    have t1 : ∑ u, x.1 (f u) = 0 := (Equiv.sum_comp f x.1).trans s1
    have t2 : ∑ v, x.2.1 (g v) = 0 := (Equiv.sum_comp g x.2.1).trans s2
    have t3 : ∑ t, x.2.2 (h t) = 0 := (Equiv.sum_comp h x.2.2).trans s3
    refine Submodule.mem_map.mpr ⟨(fun u => x.1 (f u), fun v => x.2.1 (g v),
      fun t => x.2.2 (h t)), LinearMap.mem_ker.mpr ?_, funext (fun p => ?_)⟩
    · exact Prod.ext t1 (Prod.ext t2 t3)
    · change x.1 (f p.1) + x.2.1 (g p.2) + x.2.2 (h (L p.1 p.2))
        = x.1 (f p.1) + x.2.1 (g p.2) + x.2.2 (L₀ (f p.1) (g p.2))
      rw [hiso p.1 p.2]

omit [AddCommGroup G] in
/-- **`dim H_2` is an isotopy invariant** (over every field). -/
theorem isotopy_H2_finrank {H F : Type*} [Field F] [Fintype G] [Fintype H]
    (L : G → G → G) (L₀ : H → H → H) (f g h : G ≃ H)
    (hiso : ∀ u v, h (L u v) = L₀ (f u) (g v)) :
    Module.finrank F ((LinearMap.ker (sumMap (G := G) F)).map (wordMap F L))
      = Module.finrank F ((LinearMap.ker (sumMap (G := H) F)).map (wordMap F L₀)) := by
  have hsurj : Function.Surjective (fun p : G × G => (f p.1, g p.2)) := by
    intro q
    exact ⟨(f.symm q.1, g.symm q.2),
      Prod.ext (f.apply_symm_apply q.1) (g.apply_symm_apply q.2)⟩
  have hfr : Module.finrank F
        ↥(((LinearMap.ker (sumMap (G := H) F)).map (wordMap F L₀)).map
          (pullMap F (fun p : G × G => (f p.1, g p.2))))
      = Module.finrank F ↥((LinearMap.ker (sumMap (G := H) F)).map (wordMap F L₀)) :=
    (Submodule.equivMapOfInjective (pullMap F (fun p : G × G => (f p.1, g p.2)))
      (pullMap_injective _ hsurj)
      ((LinearMap.ker (sumMap (G := H) F)).map (wordMap F L₀))).finrank_eq.symm
  rw [isotopy_H2_eq (F := F) L L₀ f g h hiso]
  exact hfr

omit [AddCommGroup G] in
/-- **`dim H_2 = 3q - 5` for every Latin square of order `q ≡ 2 (mod 4)`.** -/
theorem latin_H2_dim_mod_four_two [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) + 5
      = 3 * Fintype.card G := by
  have hne : Nonempty G := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨e0⟩ := hne
  obtain ⟨α, β, ε, h1, h2⟩ := exists_loop_isotope L hrow hcol e0
  have hrow' : ∀ u, Function.Bijective (fun v => L (α u) (β v)) :=
    fun u => (hrow (α u)).comp β.bijective
  have hcol' : ∀ v, Function.Bijective (fun u => L (α u) (β v)) :=
    fun v => (hcol (β v)).comp α.bijective
  have a := H2_dim_mod_four_two (fun u v => L (α u) (β v)) hrow' hcol' ε h1 h2 k hk
  have hiso : Module.finrank (ZMod 2)
        ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v => L (α u) (β v))))
      = Module.finrank (ZMod 2)
        ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) :=
    isotopy_H2_finrank (fun u v => L (α u) (β v)) L α β (Equiv.refl G)
      (fun _ _ => rfl)
  omega

omit [AddCommGroup G] in
/-- **Theorem 4.34 for every Latin square of order `q ≡ 2 (mod 4)`:**
`Hull_2 = H_2` if and only if `rank_2 N_3(L) = 3q - 3`, i.e. `h(L) = 1`. -/
theorem latin_hull_eq_H2_iff [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 4 * k + 2) :
    ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
        = ((LinearMap.ker (sumMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      ↔ Module.finrank (ZMod 2) (LinearMap.range (wordMap (ZMod 2) L)) + 3
          = 3 * Fintype.card G := by
  have hne : Nonempty G := Fintype.card_pos_iff.mp (by omega)
  obtain ⟨e0⟩ := hne
  have a := latin_H2_dim_mod_four_two L hrow hcol k hk
  have b := hull_finrank two_eq_zero_zmod2 L hrow hcol (2 * k + 1) (by omega) e0
  constructor
  · intro heq
    rw [heq] at b
    omega
  · intro hr
    have hle := H2_le_hull two_eq_zero_zmod2 L e0
    exact (Submodule.eq_of_le_of_finrank_eq hle (by omega)).symm

/-! ## Proposition 2.6: from a labelled `3`-net back to a Latin square

A labelled `3`-net of order `q` on a point set `P` is given by three maps
`a, b, c : P → G`: the labels of the lines of the three parallel classes
through a point (every point lies on exactly one line of each class).  Axiom
(iv) says that two lines of different classes meet in exactly one point:
`∃! p, a p = u ∧ b p = v`, and likewise for the pairs `(a, c)` and `(b, c)`.

Then `p ↦ (a p, b p)` is a bijection `ψ : P ≃ G × G`, and
`L(u, v) = c (ψ⁻¹ (u, v))` is a Latin square with `c p = L (a p) (b p)`, so
that `ψ` is an isomorphism from the given net onto the net of `L`
(`latin_of_net`).  The square `L` is determined by this property
(`latin_of_net_unique`).  Together with `latin_iff_net`, `net_row_col`,
`net_row_sym` and `net_col_sym` (the net of a Latin square satisfies axiom
(iv)), this is the bijection of Proposition 2.6. -/

omit [AddCommGroup G] in
/-- **Proposition 2.6 (converse).**  A labelled `3`-net is the net of a Latin
square. -/
theorem latin_of_net {P : Type*} (a b c : P → G)
    (hab : ∀ u v, ∃! p, a p = u ∧ b p = v)
    (hac : ∀ u t, ∃! p, a p = u ∧ c p = t)
    (hbc : ∀ v t, ∃! p, b p = v ∧ c p = t) :
    ∃ (ψ : P ≃ G × G) (L : G → G → G), (∀ p, ψ p = (a p, b p)) ∧
      (∀ p, c p = L (a p) (b p)) ∧ (∀ u, Function.Bijective (L u)) ∧
      (∀ v, Function.Bijective (fun u => L u v)) := by
  have hψ : Function.Bijective (fun p : P => (a p, b p)) := by
    constructor
    · intro p p' h
      have h1 : a p = a p' := (Prod.mk.inj h).1
      have h2 : b p = b p' := (Prod.mk.inj h).2
      obtain ⟨p0, -, hu⟩ := hab (a p') (b p')
      exact (hu p ⟨h1, h2⟩).trans (hu p' ⟨rfl, rfl⟩).symm
    · rintro ⟨u, v⟩
      obtain ⟨p, ⟨h1, h2⟩, -⟩ := hab u v
      exact ⟨p, Prod.ext h1 h2⟩
  obtain ⟨ψ, hψe⟩ : ∃ ψ : P ≃ G × G, ∀ p, ψ p = (a p, b p) :=
    ⟨Equiv.ofBijective _ hψ, fun _ => rfl⟩
  have hab' : ∀ u v, a (ψ.symm (u, v)) = u ∧ b (ψ.symm (u, v)) = v := by
    intro u v
    have h := hψe (ψ.symm (u, v))
    rw [ψ.apply_symm_apply] at h
    exact ⟨(Prod.mk.inj h).1.symm, (Prod.mk.inj h).2.symm⟩
  refine ⟨ψ, fun u v => c (ψ.symm (u, v)), hψe, fun p => ?_, fun u => ⟨?_, ?_⟩,
    fun v => ⟨?_, ?_⟩⟩
  · change c p = c (ψ.symm (a p, b p))
    rw [← hψe p, ψ.symm_apply_apply]
  · intro v v' h
    have h' : c (ψ.symm (u, v)) = c (ψ.symm (u, v')) := h
    obtain ⟨p0, -, huq⟩ := hac u (c (ψ.symm (u, v')))
    have e1 := huq (ψ.symm (u, v)) ⟨(hab' u v).1, h'⟩
    have e2 := huq (ψ.symm (u, v')) ⟨(hab' u v').1, rfl⟩
    have e3 : b (ψ.symm (u, v)) = b (ψ.symm (u, v')) := congrArg b (e1.trans e2.symm)
    rw [(hab' u v).2, (hab' u v').2] at e3
    exact e3
  · intro t
    obtain ⟨p, ⟨h1, h2⟩, -⟩ := hac u t
    refine ⟨b p, ?_⟩
    change c (ψ.symm (u, b p)) = t
    rw [← h1, ← hψe p, ψ.symm_apply_apply]
    exact h2
  · intro u u' h
    have h' : c (ψ.symm (u, v)) = c (ψ.symm (u', v)) := h
    obtain ⟨p0, -, huq⟩ := hbc v (c (ψ.symm (u', v)))
    have e1 := huq (ψ.symm (u, v)) ⟨(hab' u v).2, h'⟩
    have e2 := huq (ψ.symm (u', v)) ⟨(hab' u' v).2, rfl⟩
    have e3 : a (ψ.symm (u, v)) = a (ψ.symm (u', v)) := congrArg a (e1.trans e2.symm)
    rw [(hab' u v).1, (hab' u' v).1] at e3
    exact e3
  · intro t
    obtain ⟨p, ⟨h1, h2⟩, -⟩ := hbc v t
    refine ⟨a p, ?_⟩
    change c (ψ.symm (a p, v)) = t
    rw [← h1, ← hψe p, ψ.symm_apply_apply]
    exact h2

omit [AddCommGroup G] in
/-- **Proposition 2.6 (uniqueness).**  The Latin square of a labelled `3`-net
is determined by `c p = L (a p) (b p)`. -/
theorem latin_of_net_unique {P : Type*} (a b c : P → G)
    (hab : ∀ u v, ∃! p, a p = u ∧ b p = v) (L L' : G → G → G)
    (hL : ∀ p, c p = L (a p) (b p)) (hL' : ∀ p, c p = L' (a p) (b p)) : L = L' := by
  funext u v
  obtain ⟨p, ⟨h1, h2⟩, -⟩ := hab u v
  rw [← h1, ← h2, ← hL p, ← hL' p]

/-! ## Theorem 3.8: `Aut(C_RC) ≅ (S_q × S_q) ⋊ C_2 = S_q ≀ S_2` as an isomorphism of groups

The wreath product is realised as the type `Wr X` of triples `(b, σ, τ)` with
`b ∈ C_2 = Bool` and `σ, τ ∈ S_X`, with the multiplication of the semidirect
product `(S_X × S_X) ⋊ C_2`, where `C_2` exchanges the two factors:

  `(false, σ, τ) (b, σ', τ') = (b, σ σ', τ τ')`,
  `(true,  σ, τ) (b, σ', τ') = (¬b, σ τ', τ σ')`.

The map `(b, σ, τ) ↦ rcAut (b, σ, τ)`, i.e. `(u, v) ↦ (σ u, τ v)` for
`b = false` and `(u, v) ↦ (σ v, τ u)` for `b = true`, is a homomorphism
`Wr G → Sym(G × G)` (`rcHom`).  For `q ≥ 3` it is injective and its image is
`Aut(C_RC^⊥) = Aut(C_RC)`, so it is an isomorphism of groups
`Wr G ≃* Aut(C_RC^⊥)` (`rcMulEquiv`) and `Wr G ≃* Aut(C_RC)`
(`rcCodeMulEquiv`). -/

/-- The wreath product `S_X ≀ S_2 = (S_X × S_X) ⋊ C_2` as a set of triples. -/
structure Wr (X : Type*) where
  /-- `true` if the two coordinates are exchanged. -/
  flip : Bool
  /-- The permutation applied in the first coordinate. -/
  fst : Equiv.Perm X
  /-- The permutation applied in the second coordinate. -/
  snd : Equiv.Perm X

instance Wr.instMul {X : Type*} : Mul (Wr X) :=
  ⟨fun x y => match x.flip with
    | false => ⟨y.flip, x.fst * y.fst, x.snd * y.snd⟩
    | true => ⟨!y.flip, x.fst * y.snd, x.snd * y.fst⟩⟩

instance Wr.instOne {X : Type*} : One (Wr X) := ⟨⟨false, 1, 1⟩⟩

instance Wr.instInv {X : Type*} : Inv (Wr X) :=
  ⟨fun x => match x.flip with
    | false => ⟨false, x.fst⁻¹, x.snd⁻¹⟩
    | true => ⟨true, x.snd⁻¹, x.fst⁻¹⟩⟩

theorem Wr.false_mul' {X : Type*} (σ τ : Equiv.Perm X) (y : Wr X) :
    (⟨false, σ, τ⟩ : Wr X) * y = ⟨y.flip, σ * y.fst, τ * y.snd⟩ := rfl

theorem Wr.true_mul' {X : Type*} (σ τ : Equiv.Perm X) (y : Wr X) :
    (⟨true, σ, τ⟩ : Wr X) * y = ⟨!y.flip, σ * y.snd, τ * y.fst⟩ := rfl

theorem Wr.one_def' {X : Type*} : (1 : Wr X) = ⟨false, 1, 1⟩ := rfl

theorem Wr.false_inv' {X : Type*} (σ τ : Equiv.Perm X) :
    (⟨false, σ, τ⟩ : Wr X)⁻¹ = ⟨false, σ⁻¹, τ⁻¹⟩ := rfl

theorem Wr.true_inv' {X : Type*} (σ τ : Equiv.Perm X) :
    (⟨true, σ, τ⟩ : Wr X)⁻¹ = ⟨true, τ⁻¹, σ⁻¹⟩ := rfl

theorem Wr.mul_assoc' {X : Type*} (x y z : Wr X) : x * y * z = x * (y * z) := by
  obtain ⟨a, σ, τ⟩ := x
  obtain ⟨b, σ', τ'⟩ := y
  obtain ⟨c, σ'', τ''⟩ := z
  cases a <;> cases b <;>
    simp only [Wr.false_mul', Wr.true_mul', mul_assoc, Bool.not_true, Bool.not_false,
      Bool.not_not]

theorem Wr.one_mul' {X : Type*} (y : Wr X) : 1 * y = y := by
  obtain ⟨b, σ, τ⟩ := y
  simp only [Wr.one_def', Wr.false_mul', one_mul]

theorem Wr.inv_mul_cancel' {X : Type*} (x : Wr X) : x⁻¹ * x = 1 := by
  obtain ⟨b, σ, τ⟩ := x
  cases b <;>
    simp only [Wr.false_inv', Wr.true_inv', Wr.false_mul', Wr.true_mul',
      inv_mul_cancel, Bool.not_true, Wr.one_def']

/-- `Wr X` is a group. -/
instance Wr.instGroup {X : Type*} : Group (Wr X) :=
  Group.ofLeftAxioms Wr.mul_assoc' Wr.one_mul' Wr.inv_mul_cancel'

/-- The multiplication of `Wr X`, first factor without exchange. -/
theorem Wr.false_mul {X : Type*} (σ τ : Equiv.Perm X) (y : Wr X) :
    (⟨false, σ, τ⟩ : Wr X) * y = ⟨y.flip, σ * y.fst, τ * y.snd⟩ := rfl

/-- The multiplication of `Wr X`, first factor with exchange. -/
theorem Wr.true_mul {X : Type*} (σ τ : Equiv.Perm X) (y : Wr X) :
    (⟨true, σ, τ⟩ : Wr X) * y = ⟨!y.flip, σ * y.snd, τ * y.fst⟩ := rfl

omit [AddCommGroup G] in
/-- The homomorphism `Wr G → Sym(G × G)`, `(b, σ, τ) ↦ rcAut (b, σ, τ)`. -/
def rcHom : Wr G →* Equiv.Perm (G × G) where
  toFun x := rcAut (x.flip, x.fst, x.snd)
  map_one' := Equiv.ext (fun _ => rfl)
  map_mul' := by
    rintro ⟨a, σ, τ⟩ ⟨b, σ', τ'⟩
    cases a <;> cases b <;> exact Equiv.ext (fun _ => rfl)

omit [AddCommGroup G] in
/-- The value of `rcHom`. -/
theorem rcHom_apply (x : Wr G) : rcHom x = rcAut (x.flip, x.fst, x.snd) := rfl

omit [AddCommGroup G] in
/-- `rcHom` is injective for `q ≥ 3`. -/
theorem rcHom_injective [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    Function.Injective (rcHom (G := G)) := by
  have : Nontrivial G := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  rintro ⟨a, σ, τ⟩ ⟨b, σ', τ'⟩ h
  have h0 : rcAut (a, σ, τ) = rcAut (b, σ', τ') := h
  have h1 := rcAut_injective h0
  cases h1
  rfl

omit [AddCommGroup G] in
/-- For `q ≥ 3` the image of `rcHom` is `Aut(C_RC^⊥)`. -/
theorem rcHom_range [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    (rcHom (G := G)).range
      = autSubgroup (LinearMap.range (rcWordMap (G := G) (ZMod 2))) := by
  refine Subgroup.ext (fun e => ⟨fun he => ?_, fun he => ?_⟩)
  · obtain ⟨x, rfl⟩ := MonoidHom.mem_range.mp he
    have h : rcAut (x.flip, x.fst, x.snd) ∈ Set.range (rcAut (G := G)) := ⟨_, rfl⟩
    rw [← rc_autSubgroup_eq hq3] at h
    exact h
  · have h : e ∈ ((autSubgroup (LinearMap.range (rcWordMap (G := G) (ZMod 2)))) :
        Set (Equiv.Perm (G × G))) := he
    rw [rc_autSubgroup_eq hq3] at h
    obtain ⟨⟨b, σ, τ⟩, rfl⟩ := h
    exact MonoidHom.mem_range.mpr ⟨⟨b, σ, τ⟩, rfl⟩

omit [AddCommGroup G] in
/-- **Theorem 3.8: `Aut(C_RC^⊥) ≅ S_q ≀ S_2`** for `q ≥ 3`, as an isomorphism
of groups. -/
noncomputable def rcMulEquiv [Fintype G] (hq3 : 3 ≤ Fintype.card G) :
    Wr G ≃* ↥(autSubgroup (LinearMap.range (rcWordMap (G := G) (ZMod 2)))) :=
  (MonoidHom.ofInjective (rcHom_injective hq3)).trans
    (MulEquiv.subgroupCongr (rcHom_range hq3))

omit [AddCommGroup G] in
/-- The isomorphism `rcMulEquiv` sends `(b, σ, τ)` to `rcAut (b, σ, τ)`. -/
theorem rcMulEquiv_apply [Fintype G] (hq3 : 3 ≤ Fintype.card G) (x : Wr G) :
    (rcMulEquiv hq3 x).1 = rcAut (x.flip, x.fst, x.snd) := rfl

omit [AddCommGroup G] in
/-- **Theorem 3.8: `Aut(C_RC) ≅ S_q ≀ S_2`** for `q ≥ 3`, as an isomorphism of
groups. -/
noncomputable def rcCodeMulEquiv [Fintype G] [DecidableEq G]
    (hq3 : 3 ≤ Fintype.card G) :
    Wr G ≃* ↥(autSubgroup
      (LinearMap.ker (rcLineMatrix (G := G) (ZMod 2)).transpose.mulVecLin)) :=
  (rcMulEquiv hq3).trans
    (MulEquiv.subgroupCongr (rc_autSubgroup_code_eq (G := G) (F := ZMod 2)).symm)

/-! ## Theorem 4.24 for `m = 2`: the words of weight `4` of `C_RCD(2)^⊥` are the `12` lines

The classification of the words of weight `q` of `C_RCD(m)^⊥` was proved for
`m ≥ 3` (`rcd_dual_weight_q`).  For `m = 2`, `q = 4`, here is a direct proof.

Let `F(u, v) = A(u) + B(v) + C(u + v)` have weight `4`, and let `a, b, c ∈ F_2`
be the sums of `A, B, C`.  Two of `a, b, c` are equal.  Suppose `b = c`
(`row_word_weight_four`).

* `a ≠ b`: otherwise `F` is in the hull, whose words have weight `0` or at
  least `6` (`rcd_hull_weight_two`, from `dyadic_hull_order_four`).
* Every row sum of `F` is `b + c = 0`, so the number `r(u)` of nonzero
  entries of `F` in the row `u` is even.
* For every `u₀` the word `F + 1_{R_{u₀}}` is in the hull (its sums are
  `a + 1 = b = c`) and has weight `8 - 2 r(u₀)`.  Hence `r(u₀) ≠ 2`, so
  `r(u₀) ∈ {0, 4}`.
* As `∑ r = 4`, some `r(u₀) = 4`; then `F + 1_{R_{u₀}}` has weight `0`, i.e.
  `F = 1_{R_{u₀}}`.

The cases `a = c` and `a = b` follow by applying this to `F(v, u)` and to
`F(u + v, v)`, which are again words of `C_RCD(2)^⊥` of weight `4`
(`rcd_dual_weight_four`).  So the classification holds for all `m ≥ 2`
(`rcd_dual_weight_q_two_le`). -/

/-- **Theorem 4.31 for the subspace `Hull(C_RCD(2))`:** a word has weight `0`
or at least `6`. -/
theorem rcd_hull_weight_two
    (w : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2) → ZMod 2)
    (hw : w ∈ ((LinearMap.ker (parityMap (G := (Fin 2 → ZMod 2)) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)))) :
    ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 0 ∨
      6 ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  change ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 0 ∨
    6 ≤ ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
  have hc4 : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = 4 := by
    rw [pi_card]
    norm_num
  have h01 : ∀ a : ZMod 2,
      (if a = 0 then (0 : ℤ) else 1) = 0 ∨ (if a = 0 then (0 : ℤ) else 1) = 1 := by
    decide
  have ww : ∑ u, ∑ v,
      (1 - 2 * (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1))
      = (Fintype.card (Fin 2 → ZMod 2) : ℤ) * (Fintype.card (Fin 2 → ZMod 2) : ℤ)
        - 2 * ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    walsh_weight
      (fun u v => if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
  rw [hc4] at ww
  have eT : ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v))
      = 4 * 4
        - 2 * ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    (Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ =>
      sgn2_mul3 (x.1 u) (x.2.1 v) (x.2.2 (u + v))))).trans ww
  have key : 16
        - ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) = 0 ∨
      12 ≤ 16
        - ∑ u, ∑ v, sgn2 (x.1 u) * sgn2 (x.2.1 v) * sgn2 (x.2.2 (u + v)) :=
    dyadic_hull_order_four
      (fun u => if x.1 u = 0 then (0 : ℤ) else 1)
      (fun v => if x.2.1 v = 0 then (0 : ℤ) else 1)
      (fun t => if x.2.2 t = 0 then (0 : ℤ) else 1)
      (fun u => sgn2 (x.1 u)) (fun v => sgn2 (x.2.1 v)) (fun t => sgn2 (x.2.2 t))
      (fun u => h01 (x.1 u)) (fun v => h01 (x.2.1 v)) (fun t => h01 (x.2.2 t))
      (fun u => sgn2_eq (x.1 u)) (fun v => sgn2_eq (x.2.1 v))
      (fun t => sgn2_eq (x.2.2 t))
      (bit_sum_parity x.1 x.2.1 p1) (bit_sum_parity x.2.1 x.2.2 p2)
  rw [eT] at key
  rcases key with k | k
  · left
    linarith
  · right
    linarith

/-- **The row case.**  A word `A(u) + B(v) + C(u + v)` of weight `4` on
`F_2^2` with `∑ B = ∑ C` is the indicator function of a row. -/
theorem row_word_weight_four
    (x : ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2))
    (hbc : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0)
    (hq : ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 4) :
    ∃ u0 : (Fin 2 → ZMod 2), ∀ u v, x.1 u + x.2.1 v + x.2.2 (u + v) = if u = u0 then 1 else 0 := by
  have hc4 : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = 4 := by
    rw [pi_card]
    norm_num
  have hcompl : ∀ a : ZMod 2, (if a + 1 = 0 then (0 : ℤ) else 1)
      = 1 - (if a = 0 then (0 : ℤ) else 1) := by
    decide
  have hab : ∑ u, x.1 u + ∑ v, x.2.1 v = 1 := by
    rcases zmod2_cases (∑ u, x.1 u + ∑ v, x.2.1 v) with h | h
    · exfalso
      have hmem : wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v) x
          ∈ (LinearMap.ker (parityMap (G := (Fin 2 → ZMod 2)) (ZMod 2))).map
            (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)) :=
        Submodule.mem_map.mpr ⟨x, LinearMap.mem_ker.mpr (Prod.ext h hbc), rfl⟩
      have hW : ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 0 ∨
          6 ≤ ∑ u, ∑ v,
            (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
        rcd_hull_weight_two (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v) x) hmem
      rw [hq] at hW
      omega
    · exact h
  obtain ⟨r, hr⟩ : ∃ r : (Fin 2 → ZMod 2) → ℤ, ∀ u, r u
      = ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
    ⟨_, fun _ => rfl⟩
  have hsum : ∑ u, r u = 4 := by
    rw [← hq]
    exact Finset.sum_congr rfl (fun u _ => hr u)
  have hb : ∀ u, 0 ≤ r u ∧ r u ≤ 4 := by
    intro u
    rw [hr u]
    constructor
    · exact Finset.sum_nonneg (fun v _ => by split_ifs <;> norm_num)
    · have h1 : ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
          ≤ ∑ _v : (Fin 2 → ZMod 2), (1 : ℤ) :=
        Finset.sum_le_sum (fun v _ => by split_ifs <;> norm_num)
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at h1
      rw [hc4] at h1
      exact h1
  have heven : ∀ u, r u % 2 = 0 := by
    intro u
    have hrow0 : ∑ v, (x.1 u + x.2.1 v + x.2.2 (u + v)) = 0 :=
      (dyadic_row_sum_even two_eq_zero_zmod2 x.1 x.2.1 x.2.2 u 2
        ((pi_card 2).trans (by norm_num))).trans hbc
    have hz : ∑ v, (x.1 u + x.2.1 v + x.2.2 (u + v))
        + ∑ _v : (Fin 2 → ZMod 2), (0 : ZMod 2) = 0 := by
      rw [hrow0, Finset.sum_const_zero, add_zero]
    have e := bit_sum_parity (fun v => x.1 u + x.2.1 v + x.2.2 (u + v))
      (fun _ => (0 : ZMod 2)) hz
    have e' : (∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)) % 2
        = (∑ _v : (Fin 2 → ZMod 2), (if (0 : ZMod 2) = 0 then (0 : ℤ) else 1)) % 2 := e
    have z : ∑ _v : (Fin 2 → ZMod 2), (if (0 : ZMod 2) = 0 then (0 : ℤ) else 1) = 0 := by simp
    rw [z, ← hr u] at e'
    omega
  have key : ∀ u0 : (Fin 2 → ZMod 2), (r u0 = 0 ∨ r u0 = 4) ∧
      (r u0 = 4 → ∀ u v,
        x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v + x.2.2 (u + v) = 0) := by
    intro u0
    have hmem : wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)
          ((fun u => x.1 u + (if u = u0 then (1 : ZMod 2) else 0), x.2.1, x.2.2) :
            ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2))
        ∈ (LinearMap.ker (parityMap (G := (Fin 2 → ZMod 2)) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)) := by
      refine Submodule.mem_map.mpr
        ⟨((fun u => x.1 u + (if u = u0 then (1 : ZMod 2) else 0), x.2.1, x.2.2) :
          ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2)
            × ((Fin 2 → ZMod 2) → ZMod 2)),
          LinearMap.mem_ker.mpr (Prod.ext ?_ hbc), rfl⟩
      change ∑ u, (x.1 u + (if u = u0 then (1 : ZMod 2) else 0)) + ∑ v, x.2.1 v = 0
      have s1 : ∑ u : (Fin 2 → ZMod 2), (if u = u0 then (1 : ZMod 2) else 0) = 1 := by simp
      rw [Finset.sum_add_distrib, s1]
      linear_combination hab + two_eq_zero_zmod2
    have hW : ∑ u, ∑ v, (if x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v
            + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 0 ∨
        6 ≤ ∑ u, ∑ v, (if x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v
            + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) :=
      rcd_hull_weight_two (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)
        ((fun u => x.1 u + (if u = u0 then (1 : ZMod 2) else 0), x.2.1, x.2.2) :
          ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2)
            × ((Fin 2 → ZMod 2) → ZMod 2))) hmem
    have hρ : ∀ u, ∑ v, (if x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v
          + x.2.2 (u + v) = 0 then (0 : ℤ) else 1)
        = r u + (if u = u0 then 4 - 2 * r u0 else 0) := by
      intro u
      by_cases h : u = u0
      · rw [h]
        have e1 : (if u0 = u0 then (1 : ZMod 2) else 0) = 1 := by simp
        have e2 : (if u0 = u0 then 4 - 2 * r u0 else 0) = 4 - 2 * r u0 := by simp
        rw [e1, e2]
        have e3 : ∀ v, (if x.1 u0 + 1 + x.2.1 v + x.2.2 (u0 + v) = 0 then (0 : ℤ) else 1)
            = 1 - (if x.1 u0 + x.2.1 v + x.2.2 (u0 + v) = 0 then (0 : ℤ) else 1) := by
          intro v
          have e4 : x.1 u0 + 1 + x.2.1 v + x.2.2 (u0 + v)
              = x.1 u0 + x.2.1 v + x.2.2 (u0 + v) + 1 := by ring
          rw [e4]
          exact hcompl _
        rw [Finset.sum_congr rfl (fun v _ => e3 v), Finset.sum_sub_distrib, ← hr u0]
        simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
        rw [hc4]
        ring
      · have e1 : (if u = u0 then (1 : ZMod 2) else 0) = 0 := by simp [h]
        have e2 : (if u = u0 then 4 - 2 * r u0 else 0) = 0 := by simp [h]
        rw [e1, e2, add_zero, add_zero, hr u]
    have hWeq : ∑ u, ∑ v, (if x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v
          + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 8 - 2 * r u0 := by
      have e3 : ∑ u : (Fin 2 → ZMod 2), (if u = u0 then 4 - 2 * r u0 else 0) = 4 - 2 * r u0 := by
        simp
      rw [Finset.sum_congr rfl (fun u _ => hρ u), Finset.sum_add_distrib, hsum, e3]
      ring
    have hev := heven u0
    have hbd := hb u0
    constructor
    · rw [hWeq] at hW
      omega
    · intro h4
      have hz : ∑ u, ∑ v, (if x.1 u + (if u = u0 then (1 : ZMod 2) else 0) + x.2.1 v
          + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 0 := by
        rw [hWeq, h4]
        norm_num
      have hw0 := weight_zero (fun p : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2) =>
        x.1 p.1 + (if p.1 = u0 then (1 : ZMod 2) else 0) + x.2.1 p.2
          + x.2.2 (p.1 + p.2)) hz
      intro u v
      exact congrFun hw0 (u, v)
  have hex : ∃ u0, r u0 = 4 := by
    by_contra hno
    push Not at hno
    have h0 : ∑ u, r u = 0 :=
      Finset.sum_eq_zero (fun u _ => ((key u).1).resolve_right (hno u))
    rw [hsum] at h0
    norm_num at h0
  obtain ⟨u0, h4⟩ := hex
  refine ⟨u0, fun u v => ?_⟩
  have h := (key u0).2 h4 u v
  linear_combination h - (if u = u0 then (1 : ZMod 2) else 0) * two_eq_zero_zmod2

/-- **Theorem 4.24 for `m = 2`.**  A word of weight `4` of `C_RCD(2)^⊥` is the
indicator function of a dyadic diagonal, of a column or of a row. -/
theorem rcd_dual_weight_four
    (w : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2) → ZMod 2)
    (hw : w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : (Fin 2 → ZMod 2) => u + v)))
    (hq : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 4) :
    ∃ t : (Fin 2 → ZMod 2),
      (∀ u v, w (u, v) = if u + v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if u = t then 1 else 0) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  have hq' : ∑ u, ∑ v,
      (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 4 := hq
  have hcases : ∀ a b c : ZMod 2, b + c = 0 ∨ a + c = 0 ∨ a + b = 0 := by decide
  rcases hcases (∑ u, x.1 u) (∑ v, x.2.1 v) (∑ t, x.2.2 t) with h | h | h
  · obtain ⟨u0, h0⟩ := row_word_weight_four x h hq'
    exact ⟨u0, Or.inr (Or.inr (fun u v => h0 u v))⟩
  · have e : ∀ u v : (Fin 2 → ZMod 2), x.2.1 u + x.1 v + x.2.2 (u + v)
        = x.1 v + x.2.1 u + x.2.2 (v + u) := by
      intro u v
      rw [add_comm v u]
      ring
    have hw1 := weight_comp_equiv (swapEquiv (G := (Fin 2 → ZMod 2)))
      (fun p : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2) => x.1 p.1 + x.2.1 p.2 + x.2.2 (p.1 + p.2))
    have hw2 : ∑ u : (Fin 2 → ZMod 2), ∑ v : (Fin 2 → ZMod 2),
          (if x.1 v + x.2.1 u + x.2.2 (v + u) = 0 then (0 : ℤ) else 1)
        = ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) := hw1
    have hq2 : ∑ u, ∑ v,
        (if x.2.1 u + x.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) = 4 := by
      rw [← hq', ← hw2]
      exact Finset.sum_congr rfl (fun u _ =>
        Finset.sum_congr rfl (fun v _ => by rw [e u v]))
    obtain ⟨u0, h0⟩ := row_word_weight_four
      ((x.2.1, x.1, x.2.2) : ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2)
        × ((Fin 2 → ZMod 2) → ZMod 2)) h hq2
    exact ⟨u0, Or.inr (Or.inl (fun u v => (e v u).symm.trans (h0 v u)))⟩
  · have hbc3 : ∑ v, x.2.1 v + ∑ u, x.1 u = 0 := by
      rw [add_comm]
      exact h
    have t1 : ∀ u v : (Fin 2 → ZMod 2), v + u + v = u := by
      intro u v
      rw [add_comm v u, add_assoc, pi_add_self 2 v, add_zero]
    have e : ∀ u v : (Fin 2 → ZMod 2), x.2.2 u + x.2.1 v + x.1 (u + v)
        = x.1 (v + u) + x.2.1 v + x.2.2 (v + u + v) := by
      intro u v
      rw [t1 u v, add_comm v u]
      ring
    have hw1 := weight_comp_equiv
      (((swapEquiv (G := (Fin 2 → ZMod 2))).trans (shearEquiv (pi_add_self 2))).trans swapEquiv)
      (fun p : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2) => x.1 p.1 + x.2.1 p.2 + x.2.2 (p.1 + p.2))
    have hw2 : ∑ u : (Fin 2 → ZMod 2), ∑ v : (Fin 2 → ZMod 2),
          (if x.1 (v + u) + x.2.1 v + x.2.2 (v + u + v) = 0 then (0 : ℤ) else 1)
        = ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (u + v) = 0 then (0 : ℤ) else 1) := hw1
    have hq3 : ∑ u, ∑ v,
        (if x.2.2 u + x.2.1 v + x.1 (u + v) = 0 then (0 : ℤ) else 1) = 4 := by
      rw [← hq', ← hw2]
      exact Finset.sum_congr rfl (fun u _ =>
        Finset.sum_congr rfl (fun v _ => by rw [e u v]))
    obtain ⟨t0, h0⟩ := row_word_weight_four
      ((x.2.2, x.2.1, x.1) : ((Fin 2 → ZMod 2) → ZMod 2) × ((Fin 2 → ZMod 2) → ZMod 2)
        × ((Fin 2 → ZMod 2) → ZMod 2)) hbc3 hq3
    refine ⟨t0, Or.inl (fun u v => ?_)⟩
    have h1 := h0 (u + v) v
    have t2 : u + v + v = u := by
      rw [add_assoc, pi_add_self 2 v, add_zero]
    have h2 : x.2.2 (u + v) + x.2.1 v + x.1 (u + v + v)
        = if u + v = t0 then 1 else 0 := h1
    rw [t2] at h2
    have e5 : x.1 u + x.2.1 v + x.2.2 (u + v)
        = x.2.2 (u + v) + x.2.1 v + x.1 u := by ring
    exact e5.trans h2

/-- **Theorem 4.24 for all `m ≥ 2`.**  A word of weight `q = 2^m` of
`C_RCD(m)^⊥` is the indicator function of a dyadic diagonal, of a column or of
a row. -/
theorem rcd_dual_weight_q_two_le (m : ℕ) (hm : 2 ≤ m)
    (w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2)
    (hw : w ∈ LinearMap.range
      (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))
    (hq : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m) :
    ∃ t : (Fin m → ZMod 2),
      (∀ u v, w (u, v) = if u + v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if v = t then 1 else 0) ∨
        (∀ u v, w (u, v) = if u = t then 1 else 0) := by
  rcases Nat.lt_or_ge m 3 with h | h
  · have hm2 : m = 2 := by omega
    subst hm2
    exact rcd_dual_weight_four w hw (hq.trans (by norm_num))
  · exact rcd_dual_weight_q m h w hw hq

/-! ## Corollary 4.26 for all `m ≥ 2`

With `rcd_dual_weight_q_two_le`, Theorem 4.24 and the determination of the
automorphism group hold for every `m ≥ 2`; the arguments are those described in
the sections on Theorem 3.10 above.  In particular
`|Aut(C_RCD(2))| = 6 · 16 · |GL(2, 2)| = 576`. -/

/-- **Theorem 4.24 for `m ≥ 2`:** the words of weight `q` of `C_RCD(m)^⊥` are exactly
the lines. -/
theorem rcd_dual_min_words_two_le (m : ℕ) (hm : 2 ≤ m) :
    {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m}
      = Set.range (fun x : LineClass × (Fin m → ZMod 2) => lineWord x.1 x.2) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  ext w
  constructor
  · rintro ⟨hw, hq⟩
    obtain ⟨t, h | h | h⟩ := rcd_dual_weight_q_two_le m hm w hw hq
    · exact ⟨(LineClass.diag, t), funext (fun p => (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.col, t), funext (fun p => (h p.1 p.2).symm)⟩
    · exact ⟨(LineClass.row, t), funext (fun p => (h p.1 p.2).symm)⟩
  · rintro ⟨⟨c, t⟩, rfl⟩
    exact ⟨lineWord_mem_range c t, (lineWord_weight c t).trans hcq⟩

/-- **Theorem 4.24 for `m ≥ 2`:** `C_RCD(m)^⊥` has exactly `3q` words of minimum
weight `q`. -/
theorem rcd_dual_min_words_card_two_le (m : ℕ) (hm : 2 ≤ m) :
    Set.ncard {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m}
      = 3 * 2 ^ m := by
  have h2 : 2 ≤ Fintype.card (Fin m → ZMod 2) := by
    rw [pi_card]
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h3 : Fintype.card LineClass = 3 := rfl
  rw [rcd_dual_min_words_two_le m hm, ← Set.image_univ,
    Set.ncard_image_of_injective _ (lineWord_injective h2), Set.ncard_univ,
    Nat.card_eq_fintype_card, Fintype.card_prod, h3, pi_card]

/-- **Theorem 3.10, first step, for `m ≥ 2`:** an automorphism permutes the three
parallel classes. -/
theorem rcd_aut_classes_two_le (m : ℕ) (hm : 2 ≤ m)
    (e : (Fin m → ZMod 2) × (Fin m → ZMod 2) ≃
      (Fin m → ZMod 2) × (Fin m → ZMod 2))
    (he : ∀ w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2,
      w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) →
        (fun p => w (e p)) ∈
          LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) :
    ∃ π : LineClass → LineClass, Function.Injective π ∧
      ∀ (k : LineClass) (p q : (Fin m → ZMod 2) × (Fin m → ZMod 2)),
        lineCoord (π k) p = lineCoord (π k) q →
          lineCoord k (e p) = lineCoord k (e q) := by
  have hcq : ((Fintype.card (Fin m → ZMod 2) : ℕ) : ℤ) = (2 : ℤ) ^ m := by
    rw [pi_card]
    norm_num
  have hnt : Nontrivial (Fin m → ZMod 2) :=
    Fintype.one_lt_card_iff_nontrivial.mp (by
      rw [pi_card]
      calc 1 < 2 ^ 1 := by norm_num
        _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega))
  have key : ∀ (k : LineClass) (t : (Fin m → ZMod 2)), ∃ c : LineClass, ∃ s : (Fin m → ZMod 2),
      ∀ p, lineWord c s p = lineWord k t (e p) := by
    intro k t
    have hmem : (fun p => lineWord k t (e p)) ∈ {w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ m} :=
      ⟨he _ (lineWord_mem_range k t),
        (weight_comp_equiv e (lineWord k t)).trans ((lineWord_weight k t).trans hcq)⟩
    rw [rcd_dual_min_words_two_le m hm] at hmem
    obtain ⟨⟨c, s⟩, hj⟩ := hmem
    exact ⟨c, s, fun p => congrFun hj p⟩
  have step : ∀ k : LineClass, ∃ c : LineClass,
      ∀ p q : (Fin m → ZMod 2) × (Fin m → ZMod 2),
      lineCoord c p = lineCoord c q → lineCoord k (e p) = lineCoord k (e q) := by
    intro k
    have H : ∀ t : (Fin m → ZMod 2), ∃ c : LineClass, ∃ s : (Fin m → ZMod 2),
        ∀ p, lineCoord k (e p) = t ↔ lineCoord c p = s := by
      intro t
      obtain ⟨c, s, hj⟩ := key k t
      refine ⟨c, s, fun p => ?_⟩
      rw [← lineWord_one k t (e p), ← hj p, lineWord_one c s p]
    exact coord_trichotomy (fun p => lineCoord k (e p)) H
  choose π hπ using step
  refine ⟨π, ?_, hπ⟩
  intro k k' hkk
  by_contra hne
  obtain ⟨p, q, hpq, hl⟩ := line_two_points (G := (Fin m → ZMod 2)) (π k)
  have h1 := hπ k p q hl
  have hl' : lineCoord (π k') p = lineCoord (π k') q := by
    rw [← hkk]
    exact hl
  have h2 := hπ k' p q hl'
  exact hpq (e.injective (lineCoord_pair_inj k k' hne (e p) (e q) h1 h2))

/-- **Theorem 3.10 and Corollary 4.26 for `m ≥ 2`:** every permutation of the cells
preserving `C_RCD(m)^⊥` is `p ↦ (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)`. -/
theorem rcd_aut_form_two_le (m : ℕ) (hm : 2 ≤ m)
    (e : (Fin m → ZMod 2) × (Fin m → ZMod 2) ≃
      (Fin m → ZMod 2) × (Fin m → ZMod 2))
    (he : ∀ w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2,
      w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) →
        (fun p => w (e p)) ∈
          LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) :
    ∃ c1 c2 : LineClass, c1 ≠ c2 ∧
      ∃ (T : (Fin m → ZMod 2) →+ (Fin m → ZMod 2)) (a b : (Fin m → ZMod 2)),
        Function.Bijective T ∧
          ∀ p : (Fin m → ZMod 2) × (Fin m → ZMod 2),
            e p = (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b) := by
  obtain ⟨π, hπi, hπ⟩ := rcd_aut_classes_two_le m hm e he
  exact aut_reduce (pi_add_self m) e π hπi hπ

/-- **Theorem 3.10 and Corollary 4.26 for `m ≥ 2`, both directions.** -/
theorem rcd_aut_iff_two_le (m : ℕ) (hm : 2 ≤ m)
    (e : (Fin m → ZMod 2) × (Fin m → ZMod 2) ≃
      (Fin m → ZMod 2) × (Fin m → ZMod 2)) :
    (∀ w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2,
      w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) →
        (fun p => w (e p)) ∈
          LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) ↔
    ∃ c1 c2 : LineClass, c1 ≠ c2 ∧
      ∃ (T : (Fin m → ZMod 2) →+ (Fin m → ZMod 2)) (a b : (Fin m → ZMod 2)),
        Function.Bijective T ∧
          ∀ p : (Fin m → ZMod 2) × (Fin m → ZMod 2),
            e p = (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b) := by
  constructor
  · intro he
    exact rcd_aut_form_two_le m hm e he
  · rintro ⟨c1, c2, h12, T, a, b, -, hform⟩ w hw
    have h := form_mem_range (pi_add_self m) c1 c2 h12 T a b w hw
    obtain ⟨y, hy⟩ := LinearMap.mem_range.mp h
    have e' : (fun p : (Fin m → ZMod 2) × (Fin m → ZMod 2) =>
        w (T (lineCoord c1 p) + a, T (lineCoord c2 p) + b)) = (fun p => w (e p)) :=
      funext (fun p => (congrArg w (hform p)).symm)
    exact LinearMap.mem_range.mpr ⟨y, hy.trans e'⟩

/-- **Corollary 4.26 for `m ≥ 2`:** the automorphisms are exactly the
`rcdAut (π, T, a, b)`. -/
theorem rcd_aut_set_two_le (m : ℕ) (hm : 2 ≤ m) :
    {e : (Fin m → ZMod 2) × (Fin m → ZMod 2) ≃
        (Fin m → ZMod 2) × (Fin m → ZMod 2) |
      ∀ w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2,
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) →
          (fun p => w (e p)) ∈
            LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))}
      = Set.range (rcdAut (G := Fin m → ZMod 2)) := by
  ext e
  constructor
  · intro he
    obtain ⟨c1, c2, h12, T, a, b, hT, hform⟩ := (rcd_aut_iff_two_le m hm e).mp he
    obtain ⟨π, rfl, rfl⟩ := exists_perm_rowcol c1 c2 h12
    refine ⟨(π, AddEquiv.ofBijective T hT, a, b), Equiv.ext (fun p => ?_)⟩
    rw [rcdAut_apply]
    exact (hform p).symm
  · rintro ⟨⟨π, T, a, b⟩, rfl⟩
    exact (rcd_aut_iff_two_le m hm _).mpr ⟨π LineClass.row, π LineClass.col,
      fun h => absurd (π.injective h) (by decide), T.toAddMonoidHom, a, b, T.bijective,
      fun p => rcdAut_apply π T a b p⟩

/-- **Corollary 4.26 for `m ≥ 2`: `|Aut(C_RCD(m)^⊥)| = 6 q² |GL(m, 2)|`.** -/
theorem rcd_aut_card_two_le (m : ℕ) (hm : 2 ≤ m) :
    Set.ncard {e : (Fin m → ZMod 2) × (Fin m → ZMod 2) ≃
        (Fin m → ZMod 2) × (Fin m → ZMod 2) |
      ∀ w : (Fin m → ZMod 2) × (Fin m → ZMod 2) → ZMod 2,
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)) →
          (fun p => w (e p)) ∈
            LinearMap.range (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))}
      = 6 * (2 ^ m) ^ 2 * Nat.card ((Fin m → ZMod 2) ≃+ (Fin m → ZMod 2)) := by
  have hnt : Nontrivial (Fin m → ZMod 2) :=
    Fintype.one_lt_card_iff_nontrivial.mp (by
      rw [pi_card]
      calc 1 < 2 ^ 1 := by norm_num
        _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega))
  have h6 : (3 : ℕ).factorial = 6 := rfl
  rw [rcd_aut_set_two_le m hm, ← Set.image_univ,
    Set.ncard_image_of_injective _ rcdAut_injective, Set.ncard_univ,
    Nat.card_prod, Nat.card_prod, Nat.card_prod,
    Nat.card_eq_fintype_card (α := Equiv.Perm LineClass), Fintype.card_perm,
    lineClass_card, h6, Nat.card_eq_fintype_card (α := Fin m → ZMod 2), pi_card]
  ring

/-- **Corollary 4.26 for `m ≥ 2`:** the group `Aut(C_RCD(m)^⊥)` is the set of the
`rcdAut (π, T, a, b)`. -/
theorem rcd_autSubgroup_eq_two_le (m : ℕ) (hm : 2 ≤ m) :
    ((autSubgroup (LinearMap.range
        (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))) :
      Set (Equiv.Perm ((Fin m → ZMod 2) × (Fin m → ZMod 2))))
      = Set.range (rcdAut (G := Fin m → ZMod 2)) :=
  rcd_aut_set_two_le m hm

/-- **Corollary 4.26 for `m ≥ 2`:** the group `Aut(C_RCD(m)^⊥)` has order
`6 q² |GL(m, 2)|`. -/
theorem rcd_autSubgroup_card_two_le (m : ℕ) (hm : 2 ≤ m) :
    Set.ncard ((autSubgroup (LinearMap.range
        (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))) :
      Set (Equiv.Perm ((Fin m → ZMod 2) × (Fin m → ZMod 2))))
      = 6 * (2 ^ m) ^ 2 * Nat.card ((Fin m → ZMod 2) ≃+ (Fin m → ZMod 2)) :=
  rcd_aut_card_two_le m hm

/-- **Corollary 4.26 for `m ≥ 2`: `|Aut(C_RCD(m))| = 6 q² |GL(m, 2)|`.** -/
theorem rcd_code_autSubgroup_card_two_le (m : ℕ) (hm : 2 ≤ m) :
    Set.ncard ((autSubgroup (LinearMap.ker (lineMatrix (ZMod 2)
        (fun u v : Fin m → ZMod 2 => u + v)).transpose.mulVecLin)) :
      Set (Equiv.Perm ((Fin m → ZMod 2) × (Fin m → ZMod 2))))
      = 6 * (2 ^ m) ^ 2 * Nat.card ((Fin m → ZMod 2) ≃+ (Fin m → ZMod 2)) := by
  rw [autSubgroup_code_eq]
  exact rcd_autSubgroup_card_two_le m hm

/-! ## Corollary 4.26: `Aut(C_RCD(m)) ≅ G² ⋊ (GL(m, 2) × S_3)` as an isomorphism of groups

Let `G` be a group of exponent `2`.  The semidirect product is realised as the
type `RcdGrp G` of quadruples `(π, T, a, b)` with `π ∈ S_3` a permutation of
the three parallel classes, `T ∈ Aut(G)` and `a, b ∈ G`, the element
`(π, T, a, b)` standing for the permutation of the cells

  `p ↦ (T (lineCoord (π row) p) + a, T (lineCoord (π col) p) + b)`

(`rcdAut`).  The multiplication is the one of composition of these maps:

  `(π, T, a, b) (π', T', a', b')
     = (π' π, T T', T (lineCoord (π row) (a', b')) + a,
                    T (lineCoord (π col) (a', b')) + b)`,

so the translations `(1, 1, a, b)` form the normal subgroup `G²`, and the
quadruples `(π, T, 0, 0)` the complement `GL(m, 2) × S_3` (the class
permutation enters contravariantly).  That this is a group, and that `rcdAut`
is multiplicative, both follow from one identity (`lineCoord_affine`):

  `lineCoord k (T (lineCoord (π row) p) + a, T (lineCoord (π col) p) + b)
     = T (lineCoord (π k) p) + lineCoord k (a, b)`.

For `G = F_2^m`, `m ≥ 2`, the homomorphism `rcdHom : RcdGrp G → Sym(G × G)` is
injective with image `Aut(C_RCD(m)^⊥) = Aut(C_RCD(m))`, which gives the
isomorphisms `rcdMulEquiv` and `rcdCodeMulEquiv`. -/

/-- The coordinate of the image of a cell under
`p ↦ (T (lineCoord (π row) p) + a, T (lineCoord (π col) p) + b)`. -/
theorem lineCoord_affine (hG : ∀ x : G, x + x = 0) (k : LineClass)
    (π : Equiv.Perm LineClass) (T : AddAut G) (a b : G) (p : G × G) :
    lineCoord k (T (lineCoord (π LineClass.row) p) + a, T (lineCoord (π LineClass.col) p) + b)
      = T (lineCoord (π k) p) + lineCoord k (a, b) := by
  cases k
  · rfl
  · rfl
  · have h3 := lineCoord_third hG (π LineClass.row) (π LineClass.col) (π LineClass.diag)
      (fun h => absurd (π.injective h) (by decide))
      (fun h => absurd (π.injective h) (by decide))
      (fun h => absurd (π.injective h) (by decide)) p
    change T (lineCoord (π LineClass.row) p) + a + (T (lineCoord (π LineClass.col) p) + b)
      = T (lineCoord (π LineClass.diag) p) + (a + b)
    rw [← h3, map_add]
    abel

/-- The semidirect product `G² ⋊ (Aut(G) × S_3)` as a set of quadruples. -/
@[ext]
structure RcdGrp (G : Type*) [AddCommGroup G] where
  /-- The permutation of the three parallel classes. -/
  perm : Equiv.Perm LineClass
  /-- The automorphism of `G`. -/
  lin : AddAut G
  /-- The translation in the first coordinate. -/
  ta : G
  /-- The translation in the second coordinate. -/
  tb : G

instance RcdGrp.instMul : Mul (RcdGrp G) :=
  ⟨fun x y => ⟨y.perm * x.perm, x.lin + y.lin,
    x.lin (lineCoord (x.perm LineClass.row) (y.ta, y.tb)) + x.ta,
    x.lin (lineCoord (x.perm LineClass.col) (y.ta, y.tb)) + x.tb⟩⟩

instance RcdGrp.instOne : One (RcdGrp G) := ⟨⟨1, 0, 0, 0⟩⟩

instance RcdGrp.instInv : Inv (RcdGrp G) :=
  ⟨fun x => ⟨x.perm⁻¹, -x.lin,
    (-x.lin) (lineCoord (x.perm⁻¹ LineClass.row) (x.ta, x.tb)),
    (-x.lin) (lineCoord (x.perm⁻¹ LineClass.col) (x.ta, x.tb))⟩⟩

theorem RcdGrp.mul_assoc' [Fact (∀ x : G, x + x = 0)] (x y z : RcdGrp G) :
    x * y * z = x * (y * z) := by
  have hG : ∀ x : G, x + x = 0 := Fact.out
  refine RcdGrp.ext ?_ ?_ ?_ ?_
  · exact (mul_assoc z.perm y.perm x.perm).symm
  · exact add_assoc x.lin y.lin z.lin
  · change x.lin (y.lin (lineCoord (y.perm (x.perm LineClass.row)) (z.ta, z.tb)))
        + (x.lin (lineCoord (x.perm LineClass.row) (y.ta, y.tb)) + x.ta)
      = x.lin (lineCoord (x.perm LineClass.row)
          (y.lin (lineCoord (y.perm LineClass.row) (z.ta, z.tb)) + y.ta,
            y.lin (lineCoord (y.perm LineClass.col) (z.ta, z.tb)) + y.tb)) + x.ta
    rw [lineCoord_affine hG (x.perm LineClass.row) y.perm y.lin y.ta y.tb (z.ta, z.tb),
      map_add]
    exact (add_assoc _ _ _).symm
  · change x.lin (y.lin (lineCoord (y.perm (x.perm LineClass.col)) (z.ta, z.tb)))
        + (x.lin (lineCoord (x.perm LineClass.col) (y.ta, y.tb)) + x.tb)
      = x.lin (lineCoord (x.perm LineClass.col)
          (y.lin (lineCoord (y.perm LineClass.row) (z.ta, z.tb)) + y.ta,
            y.lin (lineCoord (y.perm LineClass.col) (z.ta, z.tb)) + y.tb)) + x.tb
    rw [lineCoord_affine hG (x.perm LineClass.col) y.perm y.lin y.ta y.tb (z.ta, z.tb),
      map_add]
    exact (add_assoc _ _ _).symm

theorem RcdGrp.one_mul' (y : RcdGrp G) : 1 * y = y := by
  refine RcdGrp.ext ?_ ?_ ?_ ?_
  · exact mul_one y.perm
  · exact zero_add y.lin
  · exact add_zero y.ta
  · exact add_zero y.tb

theorem RcdGrp.inv_mul_cancel' [Fact (∀ x : G, x + x = 0)] (x : RcdGrp G) :
    x⁻¹ * x = 1 := by
  have hG : ∀ x : G, x + x = 0 := Fact.out
  refine RcdGrp.ext ?_ ?_ ?_ ?_
  · exact mul_inv_cancel x.perm
  · exact neg_add_cancel x.lin
  · exact hG ((-x.lin) (lineCoord (x.perm⁻¹ LineClass.row) (x.ta, x.tb)))
  · exact hG ((-x.lin) (lineCoord (x.perm⁻¹ LineClass.col) (x.ta, x.tb)))

/-- `RcdGrp G` is a group when `G` has exponent `2`. -/
instance RcdGrp.instGroup [Fact (∀ x : G, x + x = 0)] : Group (RcdGrp G) :=
  Group.ofLeftAxioms RcdGrp.mul_assoc' RcdGrp.one_mul' RcdGrp.inv_mul_cancel'

/-- The multiplication of `RcdGrp G`. -/
theorem RcdGrp.mul_def [Fact (∀ x : G, x + x = 0)] (x y : RcdGrp G) :
    x * y = ⟨y.perm * x.perm, x.lin + y.lin,
      x.lin (lineCoord (x.perm LineClass.row) (y.ta, y.tb)) + x.ta,
      x.lin (lineCoord (x.perm LineClass.col) (y.ta, y.tb)) + x.tb⟩ := rfl

/-- `F_2^m` has exponent `2`. -/
instance piFact (m : ℕ) : Fact (∀ x : Fin m → ZMod 2, x + x = 0) := ⟨pi_add_self m⟩

/-- The homomorphism `RcdGrp G → Sym(G × G)`, `(π, T, a, b) ↦ rcdAut (π, T, a, b)`. -/
noncomputable def rcdHom [Fact (∀ x : G, x + x = 0)] :
    RcdGrp G →* Equiv.Perm (G × G) where
  toFun x := rcdAut (x.perm, x.lin, x.ta, x.tb)
  map_one' := by
    refine Equiv.ext (fun p => ?_)
    change (p.1 + 0, p.2 + 0) = p
    exact Prod.ext (add_zero p.1) (add_zero p.2)
  map_mul' x y := by
    have hG : ∀ x : G, x + x = 0 := Fact.out
    refine Equiv.ext (fun p => ?_)
    change (x.lin (y.lin (lineCoord (y.perm (x.perm LineClass.row)) p))
          + (x.lin (lineCoord (x.perm LineClass.row) (y.ta, y.tb)) + x.ta),
        x.lin (y.lin (lineCoord (y.perm (x.perm LineClass.col)) p))
          + (x.lin (lineCoord (x.perm LineClass.col) (y.ta, y.tb)) + x.tb))
      = (x.lin (lineCoord (x.perm LineClass.row)
            (y.lin (lineCoord (y.perm LineClass.row) p) + y.ta,
              y.lin (lineCoord (y.perm LineClass.col) p) + y.tb)) + x.ta,
          x.lin (lineCoord (x.perm LineClass.col)
            (y.lin (lineCoord (y.perm LineClass.row) p) + y.ta,
              y.lin (lineCoord (y.perm LineClass.col) p) + y.tb)) + x.tb)
    rw [lineCoord_affine hG (x.perm LineClass.row) y.perm y.lin y.ta y.tb p,
      lineCoord_affine hG (x.perm LineClass.col) y.perm y.lin y.ta y.tb p, map_add, map_add]
    exact Prod.ext (add_assoc _ _ _).symm (add_assoc _ _ _).symm

/-- The value of `rcdHom`. -/
theorem rcdHom_apply [Fact (∀ x : G, x + x = 0)] (x : RcdGrp G) :
    rcdHom x = rcdAut (x.perm, x.lin, x.ta, x.tb) := rfl

/-- `rcdHom` is injective for a nontrivial group. -/
theorem rcdHom_injective [Fact (∀ x : G, x + x = 0)] [Nontrivial G] :
    Function.Injective (rcdHom (G := G)) := by
  rintro ⟨π, T, a, b⟩ ⟨π', T', a', b'⟩ h
  have h0 : rcdAut (π, T, a, b) = rcdAut (π', T', a', b') := h
  have h1 := rcdAut_injective h0
  cases h1
  rfl

/-- `rcdHom` is injective on `F_2^m`, `m ≥ 2`. -/
theorem rcdHom_injective_pi (m : ℕ) (hm : 2 ≤ m) :
    Function.Injective (rcdHom (G := Fin m → ZMod 2)) := by
  have hnt : Nontrivial (Fin m → ZMod 2) :=
    Fintype.one_lt_card_iff_nontrivial.mp (by
      rw [pi_card]
      calc 1 < 2 ^ 1 := by norm_num
        _ ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) (by omega))
  exact rcdHom_injective

/-- For `m ≥ 2` the image of `rcdHom` is `Aut(C_RCD(m)^⊥)`. -/
theorem rcdHom_range (m : ℕ) (hm : 2 ≤ m) :
    (rcdHom (G := Fin m → ZMod 2)).range
      = autSubgroup (LinearMap.range
          (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v))) := by
  refine Subgroup.ext (fun e => ⟨fun he => ?_, fun he => ?_⟩)
  · obtain ⟨x, rfl⟩ := MonoidHom.mem_range.mp he
    have h : rcdAut (x.perm, x.lin, x.ta, x.tb)
        ∈ Set.range (rcdAut (G := Fin m → ZMod 2)) := ⟨_, rfl⟩
    rw [← rcd_autSubgroup_eq_two_le m hm] at h
    exact h
  · have h : e ∈ ((autSubgroup (LinearMap.range
          (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))) :
        Set (Equiv.Perm ((Fin m → ZMod 2) × (Fin m → ZMod 2)))) := he
    rw [rcd_autSubgroup_eq_two_le m hm] at h
    obtain ⟨⟨π, T, a, b⟩, rfl⟩ := h
    exact MonoidHom.mem_range.mpr ⟨⟨π, T, a, b⟩, rfl⟩

/-- **Corollary 4.26: `Aut(C_RCD(m)^⊥) ≅ G² ⋊ (GL(m, 2) × S_3)`** for `m ≥ 2`, as
an isomorphism of groups. -/
noncomputable def rcdMulEquiv (m : ℕ) (hm : 2 ≤ m) :
    RcdGrp (Fin m → ZMod 2) ≃* ↥(autSubgroup (LinearMap.range
      (wordMap (ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)))) :=
  (MonoidHom.ofInjective (rcdHom_injective_pi m hm)).trans
    (MulEquiv.subgroupCongr (rcdHom_range m hm))

/-- The isomorphism `rcdMulEquiv` sends `(π, T, a, b)` to `rcdAut (π, T, a, b)`. -/
theorem rcdMulEquiv_apply (m : ℕ) (hm : 2 ≤ m) (x : RcdGrp (Fin m → ZMod 2)) :
    (rcdMulEquiv m hm x).1 = rcdAut (x.perm, x.lin, x.ta, x.tb) := rfl

/-- **Corollary 4.26: `Aut(C_RCD(m)) ≅ G² ⋊ (GL(m, 2) × S_3)`** for `m ≥ 2`, as an
isomorphism of groups. -/
noncomputable def rcdCodeMulEquiv (m : ℕ) (hm : 2 ≤ m) :
    RcdGrp (Fin m → ZMod 2) ≃* ↥(autSubgroup (LinearMap.ker (lineMatrix (ZMod 2)
      (fun u v : Fin m → ZMod 2 => u + v)).transpose.mulVecLin)) :=
  (rcdMulEquiv m hm).trans
    (MulEquiv.subgroupCongr
      (autSubgroup_code_eq (F := ZMod 2) (fun u v : Fin m → ZMod 2 => u + v)).symm)

/-! ## The order of `GL(m, 2)` and the parameters of the I-Ching table (`m = 3`)

The additive automorphisms of `F_2^m` are its `F_2`-linear automorphisms
(`addEquivLinearEquiv`), so their number is `|GL(m, 2)| = ∏_{i<m} (2^m - 2^i)`
(`addAut_card`, from Mathlib's `Matrix.card_GL_field`).  Hence, for `m ≥ 2`,

  `|Aut(C_RCD(m))| = 6 · 2^{2m} · ∏_{i<m} (2^m - 2^i)`   (`rcd_aut_order`),

the formula of Corollary 4.26.  For the ordinary `8 × 8` I-Ching table, `m = 3`
and `q = 8`, the general theorems give the numbers quoted in the paper:

* `dim C_RCD(3) = 45`, `dim C_RCD(3)^⊥ = 19`, `dim Hull = 17`
  (`iching_code_dim`, `iching_dual_dim`, `iching_hull_dim`);
* `C_RCD(3)^⊥` has `24` words of minimum weight `8`, the hull has `84` words of
  minimum weight `16`, and `C_RCD(3)` has `112` words of minimum weight `4`
  (`iching_dual_min_words_card`, `iching_hull_min_words_card`,
  `iching_weight_four_card`);
* `|Aut(C_RCD(3))| = 64 · 168 · 6 = 64512` and `|Aut(C_RC(3))| = 2 (8!)² =
  3251404800` (`iching_aut_order`, `iching_rc_aut_order`). -/

/-- The additive automorphisms of `F_2^m` are the `F_2`-linear automorphisms. -/
def addEquivLinearEquiv (m : ℕ) :
    ((Fin m → ZMod 2) ≃+ (Fin m → ZMod 2)) ≃ ((Fin m → ZMod 2) ≃ₗ[ZMod 2] (Fin m → ZMod 2)) where
  toFun T := T.toLinearEquiv (fun c x => by
    rcases zmod2_cases c with h | h
    · rw [h, zero_smul, zero_smul, map_zero]
    · rw [h, one_smul, one_smul])
  invFun L := L.toAddEquiv
  left_inv _ := AddEquiv.ext (fun _ => rfl)
  right_inv _ := LinearEquiv.ext (fun _ => rfl)

/-- **`|GL(m, 2)| = ∏_{i<m} (2^m - 2^i)`** as the number of automorphisms of
the group `F_2^m`. -/
theorem addAut_card (m : ℕ) :
    Nat.card ((Fin m → ZMod 2) ≃+ (Fin m → ZMod 2)) = ∏ i : Fin m, (2 ^ m - 2 ^ (i : ℕ)) := by
  have e2 := (LinearMap.GeneralLinearGroup.generalLinearEquiv (ZMod 2) (Fin m → ZMod 2)).toEquiv
  have e3 := (Matrix.GeneralLinearGroup.toLin (n := Fin m) (R := ZMod 2)).toEquiv
  rw [Nat.card_congr (addEquivLinearEquiv m), Nat.card_congr e2.symm,
    Nat.card_congr e3.symm, Matrix.card_GL_field, ZMod.card]

/-- **Corollary 4.26: `|Aut(C_RCD(m))| = 6 · 2^{2m} · ∏_{i<m} (2^m - 2^i)`** for
`m ≥ 2`. -/
theorem rcd_aut_order (m : ℕ) (hm : 2 ≤ m) :
    Set.ncard ((autSubgroup (LinearMap.ker (lineMatrix (ZMod 2)
        (fun u v : Fin m → ZMod 2 => u + v)).transpose.mulVecLin)) :
      Set (Equiv.Perm ((Fin m → ZMod 2) × (Fin m → ZMod 2))))
      = 6 * (2 ^ m) ^ 2 * ∏ i : Fin m, (2 ^ m - 2 ^ (i : ℕ)) := by
  rw [rcd_code_autSubgroup_card_two_le m hm, addAut_card m]

/-- `|F_2^3| = 8`. -/
theorem iching_pi_card : Fintype.card (Fin 3 → ZMod 2) = 8 := (pi_card 3).trans (by norm_num)

/-- **The I-Ching table: `dim C_RCD(3) = 45`.** -/
theorem iching_code_dim :
    Module.finrank (ZMod 2)
        (LinearMap.ker (lineMatrix (ZMod 2)
          (fun u v : Fin 3 → ZMod 2 => u + v)).transpose.mulVecLin) = 45 := by
  have a := rcd_code_finrank 3
  rw [iching_pi_card] at a
  omega

/-- **The I-Ching table: `dim C_RCD(3)^⊥ = 19`.** -/
theorem iching_dual_dim :
    Module.finrank (ZMod 2)
        (LinearMap.range (wordMap (ZMod 2) (fun u v : Fin 3 → ZMod 2 => u + v)))
      = 19 := by
  have a := rcd_range_finrank 3
  rw [iching_pi_card] at a
  omega

/-- **The I-Ching table: `dim Hull(C_RCD(3)) = 17`.** -/
theorem iching_hull_dim :
    Module.finrank (ZMod 2)
        ((LinearMap.ker (parityMap (G := Fin 3 → ZMod 2) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : Fin 3 → ZMod 2 => u + v))) = 17 := by
  have a := rcd_hull_dim 3 (by norm_num)
  rw [iching_pi_card] at a
  omega

/-- **The I-Ching table:** `C_RCD(3)^⊥` has exactly `24` words of minimum
weight `8`. -/
theorem iching_dual_min_words_card :
    Set.ncard {w : (Fin 3 → ZMod 2) × (Fin 3 → ZMod 2) → ZMod 2 |
        w ∈ LinearMap.range (wordMap (ZMod 2) (fun u v : Fin 3 → ZMod 2 => u + v)) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = (2 : ℤ) ^ 3}
      = 24 :=
  (rcd_dual_min_words_card 3 (by norm_num)).trans (by norm_num)

/-- **The I-Ching table:** `Hull(C_RCD(3))` has exactly `84` words of minimum
weight `16`. -/
theorem iching_hull_min_words_card :
    Set.ncard {w : (Fin 3 → ZMod 2) × (Fin 3 → ZMod 2) → ZMod 2 |
        w ∈ ((LinearMap.ker (parityMap (G := Fin 3 → ZMod 2) (ZMod 2))).map
          (wordMap (ZMod 2) (fun u v : Fin 3 → ZMod 2 => u + v))) ∧
          ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 2 * (2 : ℤ) ^ 3}
      = 84 :=
  (rcd_hull_min_words_card 3 (by norm_num)).trans (by decide)

/-- **The I-Ching table:** `C_RCD(3)` has exactly `112` words of minimum
weight `4` (the intercalates). -/
theorem iching_weight_four_card :
    ((orderedIntercalates (fun u v : Fin 3 → ZMod 2 => u + v)).image
      (fun t : (Fin 3 → ZMod 2) × (Fin 3 → ZMod 2) × (Fin 3 → ZMod 2) × (Fin 3 → ZMod 2) =>
        intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2)).card = 112 := by
  have a := dyadic_weight_four_card (G := Fin 3 → ZMod 2) (pi_add_self 3)
  rw [iching_pi_card] at a
  omega

/-- **The I-Ching table: `|Aut(C_RCD(3))| = 64 · 168 · 6 = 64512`.** -/
theorem iching_aut_order :
    Set.ncard ((autSubgroup (LinearMap.ker (lineMatrix (ZMod 2)
        (fun u v : Fin 3 → ZMod 2 => u + v)).transpose.mulVecLin)) :
      Set (Equiv.Perm ((Fin 3 → ZMod 2) × (Fin 3 → ZMod 2)))) = 64512 := by
  have e : 6 * (2 ^ 3) ^ 2 * ∏ i : Fin 3, (2 ^ 3 - 2 ^ (i : ℕ)) = 64512 := by decide
  exact (rcd_aut_order 3 (by norm_num)).trans e

/-- **The I-Ching table: `|Aut(C_RC(3))| = 2 (8!)² = 3251404800`.** -/
theorem iching_rc_aut_order :
    Set.ncard ((autSubgroup (LinearMap.ker
        (rcLineMatrix (G := Fin 3 → ZMod 2) (ZMod 2)).transpose.mulVecLin)) :
      Set (Equiv.Perm ((Fin 3 → ZMod 2) × (Fin 3 → ZMod 2)))) = 3251404800 := by
  have h3 : 3 ≤ Fintype.card (Fin 3 → ZMod 2) := by
    rw [iching_pi_card]
    norm_num
  have a := rc_code_autSubgroup_card (G := Fin 3 → ZMod 2) h3
  rw [iching_pi_card] at a
  have e : 2 * Nat.factorial 8 * Nat.factorial 8 = 3251404800 := by decide
  exact a.trans e

/-! ## Single statements for Theorem 3.2, Lemma 4.21, Theorems 4.15, 4.23, 4.31 and Proposition 4.30

The ingredients of these results were already in the file; here they are
assembled into statements matching the paper.

* **Theorem 3.2, `d(C_RC) = 4`:** every nonzero word of `C_RC` has weight at
  least `4` (`rc_code_min_distance`) and the indicator function of a rectangle
  is a word of weight `4` (`rc_code_weight_four`).
* **Lemma 4.21:** for a Latin square of even order `q`, a word `F` of `C_L^⊥`
  with `wt(F) < q` lies in the hull (`dual_light_mem_hull`), hence in `C_L`
  (`hull_le_code`, `dual_light_mem_code`): if `b + c = 1` every row sum of `F`
  is `1`, so every row meets the support and `wt(F) ≥ q`; likewise for the
  columns, and `a + b = (a + c) + (b + c)`.  Consequently `d(C_L^⊥) ≥ 4` for
  `q ≥ 4` (`dual_min_distance_ge_four`).
* **Theorem 4.15:** the words of `C_L` have even weight (`code_weight_even`);
  `C_L` has a word of weight `4` iff `L` has an intercalate
  (`code_weight_four_iff_intercalate`), and otherwise `d(C_L) ≥ 6`
  (`code_weight_ge_six`).
* **Theorem 4.23, `d(C_{L*}^⊥) = 4`** (`lstar_dual_min_distance`).
* **Proposition 4.30:** `Hull ⊆ C_L` and `Hull ⊆ C_L^⊥` (`hull_le_code`,
  `hull_le_dual`); the sum of three lines, one of each class, is a word of the
  hull of weight `3q - 6` if the lines are not concurrent
  (`three_lines_mem_hull`, `three_lines_word_weight`); and a word of weight `4`
  of `C_L^⊥` lies in the hull when `q ≥ 6` (`dual_light_mem_hull`).
* **Theorem 4.31, `m = 2`:** `d(Hull(C_RCD(2))) = 6` (`rcd_hull_two_min_distance`). -/

omit [AddCommGroup G] in
/-- **Theorem 3.2: `d(C_RC) ≥ 4`.** -/
theorem rc_code_min_distance [Fintype G] [DecidableEq G] (x : G × G → ZMod 2)
    (hx : x ∈ LinearMap.ker (rcLineMatrix (G := G) (ZMod 2)).transpose.mulVecLin)
    (hne : x ≠ 0) :
    4 ≤ ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) := by
  obtain ⟨hr, hc⟩ := (mem_ker_rcLineMatrix_iff x).mp hx
  obtain ⟨p, hp⟩ := Function.ne_iff.mp hne
  have hp' : (fun u v => x (u, v)) p.1 p.2 ≠ 0 := hp
  have h : 4 ≤ (Finset.univ.filter (fun q : G × G => x q ≠ 0)).card :=
    codeword_weight_ge_four (fun u v => x (u, v)) hr hc p.1 p.2 hp'
  rw [weight_eq_card x]
  exact_mod_cast h

omit [AddCommGroup G] in
/-- **Theorem 3.2: `d(C_RC) = 4`.**  The indicator function of a rectangle is a
word of `C_RC` of weight `4`. -/
theorem rc_code_weight_four [Fintype G] [DecidableEq G] (u u' v v' : G)
    (hu' : u' ≠ u) (hv' : v' ≠ v) :
    intercalateWord u u' v v'
        ∈ LinearMap.ker (rcLineMatrix (G := G) (ZMod 2)).transpose.mulVecLin ∧
      ∑ r, ∑ c, (if intercalateWord u u' v v' (r, c) = 0 then (0 : ℤ) else 1) = 4 := by
  have h := rectangle_codeword_rc u u' v v'
    (fun r c => intercalateWord u u' v v' (r, c)) (fun _ _ => rfl)
  exact ⟨(mem_ker_rcLineMatrix_iff (intercalateWord u u' v v')).mpr ⟨h.1, h.2⟩,
    intercalateWord_weight u u' v v' hu' hv'⟩

omit [AddCommGroup G] in
/-- A function which is nonzero somewhere in every row has weight at least `q`. -/
theorem weight_ge_of_rows [Fintype G] (F : G → G → ZMod 2)
    (h : ∀ u, ∃ v, F u v ≠ 0) :
    (Fintype.card G : ℤ) ≤ ∑ u, ∑ v, (if F u v = 0 then (0 : ℤ) else 1) := by
  have h1 : ∀ u, (1 : ℤ) ≤ ∑ v, (if F u v = 0 then (0 : ℤ) else 1) := by
    intro u
    obtain ⟨v, hv⟩ := h u
    have e : (if F u v = 0 then (0 : ℤ) else 1) = 1 := by simp [hv]
    have hle := Finset.single_le_sum (f := fun c => (if F u c = 0 then (0 : ℤ) else 1))
      (s := Finset.univ) (fun c _ => by
        change (0 : ℤ) ≤ (if F u c = 0 then (0 : ℤ) else 1)
        split_ifs <;> norm_num) (Finset.mem_univ v)
    have hle' : (if F u v = 0 then (0 : ℤ) else 1)
        ≤ ∑ c, (if F u c = 0 then (0 : ℤ) else 1) := hle
    rw [e] at hle'
    exact hle'
  have e1 : ∑ _u : G, (1 : ℤ) = (Fintype.card G : ℤ) := by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  rw [← e1]
  exact Finset.sum_le_sum (fun u _ => h1 u)

omit [AddCommGroup G] in
/-- **Lemma 4.21.**  For a Latin square of even order `q`, a word of `C_L^⊥` of
weight less than `q` lies in the hull. -/
theorem dual_light_mem_hull [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 2 * k) (w : G × G → ZMod 2)
    (hw : w ∈ LinearMap.range (wordMap (ZMod 2) L))
    (hlt : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) < (Fintype.card G : ℤ)) :
    w ∈ ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) := by
  obtain ⟨x, rfl⟩ := LinearMap.mem_range.mp hw
  have hlt' : ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (L u v) = 0 then (0 : ℤ) else 1)
      < (Fintype.card G : ℤ) := hlt
  have hbc : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := by
    by_contra hne
    have hex : ∀ u, ∃ v, x.1 u + x.2.1 v + x.2.2 (L u v) ≠ 0 := by
      intro u
      by_contra hall
      push Not at hall
      exact hne ((row_sum_even two_eq_zero_zmod2 L hrow x.1 x.2.1 x.2.2 u k hk).symm.trans
        (Finset.sum_eq_zero (fun v _ => hall v)))
    have hge : (Fintype.card G : ℤ)
        ≤ ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (L u v) = 0 then (0 : ℤ) else 1) :=
      weight_ge_of_rows (fun u v => x.1 u + x.2.1 v + x.2.2 (L u v)) hex
    linarith
  have hac : ∑ u, x.1 u + ∑ t, x.2.2 t = 0 := by
    by_contra hne
    have hex : ∀ v, ∃ u, x.1 u + x.2.1 v + x.2.2 (L u v) ≠ 0 := by
      intro v
      by_contra hall
      push Not at hall
      exact hne ((col_sum_even two_eq_zero_zmod2 L hcol x.1 x.2.1 x.2.2 v k hk).symm.trans
        (Finset.sum_eq_zero (fun u _ => hall u)))
    have hge : (Fintype.card G : ℤ)
        ≤ ∑ v, ∑ u, (if x.1 u + x.2.1 v + x.2.2 (L u v) = 0 then (0 : ℤ) else 1) :=
      weight_ge_of_rows (fun v u => x.1 u + x.2.1 v + x.2.2 (L u v)) hex
    have hsw : ∑ v, ∑ u, (if x.1 u + x.2.1 v + x.2.2 (L u v) = 0 then (0 : ℤ) else 1)
        = ∑ u, ∑ v, (if x.1 u + x.2.1 v + x.2.2 (L u v) = 0 then (0 : ℤ) else 1) :=
      Finset.sum_comm
    linarith
  have hab : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := by
    linear_combination hac + hbc - (∑ t, x.2.2 t) * two_eq_zero_zmod2
  exact Submodule.mem_map.mpr ⟨x, LinearMap.mem_ker.mpr (Prod.ext hab hbc), rfl⟩

omit [AddCommGroup G] in
/-- **Proposition 4.30: `Hull(C_L) ⊆ C_L^⊥`.** -/
theorem hull_le_dual [Fintype G] (L : G → G → G) :
    ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      ≤ LinearMap.range (wordMap (ZMod 2) L) := by
  intro w hw
  obtain ⟨x, _, rfl⟩ := Submodule.mem_map.mp hw
  exact LinearMap.mem_range_self _ x

omit [AddCommGroup G] in
/-- **Proposition 4.30: `Hull(C_L) ⊆ C_L`** for a Latin square of even order. -/
theorem hull_le_code [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) :
    ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L))
      ≤ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin := by
  intro w hw
  obtain ⟨x, hx, rfl⟩ := Submodule.mem_map.mp hw
  have hx0 := LinearMap.mem_ker.mp hx
  have p1 : ∑ u, x.1 u + ∑ v, x.2.1 v = 0 := congrArg Prod.fst hx0
  have p2 : ∑ v, x.2.1 v + ∑ t, x.2.2 t = 0 := congrArg Prod.snd hx0
  obtain ⟨h1, h2, h3⟩ := (hull_iff_parity_zero two_eq_zero_zmod2 L hrow hcol
    x.1 x.2.1 x.2.2 k hk u0).mpr ⟨p1, p2⟩
  refine (mem_ker_lineMatrix_iff L (wordMap (ZMod 2) L x)).mpr
    ⟨fun u => h1 u, fun v => h2 v, fun t => ?_⟩
  have e : ∀ u v, (if L u v = t then (x.1 u + x.2.1 v + x.2.2 (L u v)) else 0)
      = x.1 u * (if L u v = t then 1 else 0) + x.2.1 v * (if L u v = t then 1 else 0)
        + x.2.2 (L u v) * (if L u v = t then 1 else 0) := by
    intro u v
    by_cases h : L u v = t
    · simp [h]
    · simp [h]
  exact (Finset.sum_congr rfl (fun u _ =>
    Finset.sum_congr rfl (fun v _ => e u v))).trans (h3 t)

omit [AddCommGroup G] in
/-- **Lemma 4.21.**  For a Latin square of even order `q`, a word of `C_L^⊥` of
weight less than `q` is a word of `C_L`. -/
theorem dual_light_mem_code [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 2 * k) (u0 : G) (w : G × G → ZMod 2)
    (hw : w ∈ LinearMap.range (wordMap (ZMod 2) L))
    (hlt : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) < (Fintype.card G : ℤ)) :
    w ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin :=
  hull_le_code L hrow hcol k hk u0 (dual_light_mem_hull L hrow hcol k hk w hw hlt)

omit [AddCommGroup G] in
/-- **Lemma 4.21: `d(C_L^⊥) ≥ 4`** for a Latin square of even order `q ≥ 4`. -/
theorem dual_min_distance_ge_four [Fintype G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (k : ℕ) (hk : Fintype.card G = 2 * k) (hq4 : 4 ≤ Fintype.card G) (u0 : G)
    (w : G × G → ZMod 2) (hw : w ∈ LinearMap.range (wordMap (ZMod 2) L))
    (hne : w ≠ 0) :
    4 ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) := by
  classical
  by_cases hlt : ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) < (Fintype.card G : ℤ)
  · exact code_min_distance L w (dual_light_mem_code L hrow hcol k hk u0 w hw hlt) hne
  · push Not at hlt
    have h4 : (4 : ℤ) ≤ (Fintype.card G : ℤ) := by exact_mod_cast hq4
    linarith

omit [AddCommGroup G] in
/-- **Theorem 4.15:** every word of `C_L` has even weight. -/
theorem code_weight_even [Fintype G] [DecidableEq G] (L : G → G → G)
    (x : G × G → ZMod 2) (hx : x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin) :
    (∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1)) % 2 = 0 := by
  obtain ⟨hr, _, _⟩ := (mem_ker_lineMatrix_iff L x).mp hx
  have hadd : ∀ a b : ℤ, a % 2 = 0 → b % 2 = 0 → (a + b) % 2 = 0 :=
    fun a b ha hb => by omega
  have h0 : (0 : ℤ) % 2 = 0 := by norm_num
  have hbase : ∀ u ∈ (Finset.univ : Finset G),
      (∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1)) % 2 = 0 := by
    intro u _
    have hz : ∑ v, x (u, v) + ∑ _v : G, (0 : ZMod 2) = 0 := by
      rw [hr u, Finset.sum_const_zero, add_zero]
    have e := bit_sum_parity (fun v => x (u, v)) (fun _ => (0 : ZMod 2)) hz
    have e' : (∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1)) % 2
        = (∑ _v : G, (if (0 : ZMod 2) = 0 then (0 : ℤ) else 1)) % 2 := e
    have z : ∑ _v : G, (if (0 : ZMod 2) = 0 then (0 : ℤ) else 1) = 0 := by simp
    rw [z] at e'
    omega
  exact Finset.sum_induction (fun u => ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1))
    (fun z => z % 2 = 0) hadd h0 hbase

omit [AddCommGroup G] in
/-- **Theorem 4.15: `C_L` has a word of weight `4` if and only if `L` has an
intercalate.** -/
theorem code_weight_four_iff_intercalate [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) :
    (∃ x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin,
        ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) = 4)
      ↔ ∃ t, t ∈ orderedIntercalates L := by
  constructor
  · rintro ⟨x, hx, hw⟩
    obtain ⟨t, ht, _⟩ := (weight_four_iff L hrow hcol x).mp ⟨hx, hw⟩
    exact ⟨t, ht⟩
  · rintro ⟨t, ht⟩
    have h := (weight_four_iff L hrow hcol
      (intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2)).mpr ⟨t, ht, rfl⟩
    exact ⟨intercalateWord t.1 t.2.1 t.2.2.1 t.2.2.2, h.1, h.2⟩

omit [AddCommGroup G] in
/-- **Theorem 4.15: if `L` has no intercalate, then `d(C_L) ≥ 6`.** -/
theorem code_weight_ge_six [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v))
    (hno : ∀ t, t ∉ orderedIntercalates L) (x : G × G → ZMod 2)
    (hx : x ∈ LinearMap.ker (lineMatrix (ZMod 2) L).transpose.mulVecLin) (hne : x ≠ 0) :
    6 ≤ ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) := by
  have h4 := code_min_distance L x hx hne
  have hev := code_weight_even L x hx
  have hn4 : ∑ u, ∑ v, (if x (u, v) = 0 then (0 : ℤ) else 1) ≠ 4 := by
    intro h
    obtain ⟨t, ht, _⟩ := (weight_four_iff L hrow hcol x).mp ⟨hx, h⟩
    exact hno t ht
  omega

/-- **Theorem 4.23: `d(C_{L*}^⊥) = 4`.**  Let `G` have exponent `2` and even
order `q ≥ 4`, and let `φ : G → F_2` be a homomorphism with `φ(a) = 1`.  Every
nonzero word of `C_{L*}^⊥` has weight at least `4`, and there is a word of
weight `4`. -/
theorem lstar_dual_min_distance [Fintype G] [DecidableEq G] (hG : ∀ x : G, x + x = 0)
    (a : G) (φ : G →+ ZMod 2) (hφa : φ a = 1)
    (k : ℕ) (hk : Fintype.card G = 2 * k) (hq4 : 4 ≤ Fintype.card G) :
    (∀ w ∈ LinearMap.range (wordMap (ZMod 2) (lstar a)), w ≠ 0 →
        4 ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1)) ∧
      ∃ w ∈ LinearMap.range (wordMap (ZMod 2) (lstar a)),
        ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 4 := by
  have ha : a ≠ 0 := by
    intro h
    rw [h, map_zero] at hφa
    exact absurd hφa (by decide)
  refine ⟨fun w hw hne => dual_min_distance_ge_four (lstar a)
    (lstar_row_bijective hG a ha) (lstar_col_bijective hG a ha) k hk hq4 a w hw hne, ?_⟩
  exact ⟨wordMap (ZMod 2) (lstar a)
      ((fun u => φ u + 1, fun v => φ v + 1, fun t => φ t) :
        ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))),
    LinearMap.mem_range_self _ _, lstar_word_weight hG a φ hφa⟩

omit [AddCommGroup G] in
/-- **Proposition 4.30:** the sum `1_{R_x} + 1_{C_y} + 1_{T_t}` of three lines, one
of each class, is a word of the hull. -/
theorem three_lines_mem_hull [Fintype G] [DecidableEq G] (L : G → G → G) (x y t : G) :
    wordMap (ZMod 2) L
        ((fun u => if u = x then 1 else 0, fun v => if v = y then 1 else 0,
          fun s => if s = t then 1 else 0) : ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2)))
      ∈ ((LinearMap.ker (parityMap (G := G) (ZMod 2))).map (wordMap (ZMod 2) L)) := by
  refine Submodule.mem_map.mpr ⟨_, ?_, rfl⟩
  rw [LinearMap.mem_ker]
  have s1 : ∑ u, (if u = x then (1 : ZMod 2) else 0) = 1 := by simp
  have s2 : ∑ v, (if v = y then (1 : ZMod 2) else 0) = 1 := by simp
  have s3 : ∑ s, (if s = t then (1 : ZMod 2) else 0) = 1 := by simp
  refine Prod.ext ?_ ?_
  · change ∑ u, (if u = x then (1 : ZMod 2) else 0)
        + ∑ v, (if v = y then (1 : ZMod 2) else 0) = 0
    rw [s1, s2]
    decide
  · change ∑ v, (if v = y then (1 : ZMod 2) else 0)
        + ∑ s, (if s = t then (1 : ZMod 2) else 0) = 0
    rw [s2, s3]
    decide

omit [AddCommGroup G] in
/-- **Proposition 4.30:** the sum of three lines, one of each class and not
concurrent, has weight `3q - 6`. -/
theorem three_lines_word_weight [Fintype G] [DecidableEq G] (L : G → G → G)
    (hrow : ∀ u, Function.Bijective (L u))
    (hcol : ∀ v, Function.Bijective (fun u => L u v)) (x y t : G) (hne : L x y ≠ t) :
    ∑ u, ∑ v, (if wordMap (ZMod 2) L
        ((fun u => if u = x then 1 else 0, fun v => if v = y then 1 else 0,
          fun s => if s = t then 1 else 0) :
            ((G → ZMod 2) × (G → ZMod 2) × (G → ZMod 2))) (u, v) = 0
        then (0 : ℤ) else 1)
      = 3 * (Fintype.card G : ℤ) - 6 := by
  have g : ∀ a b c : ZMod 2, (if a + b + c = 0 then (0 : ℤ) else 1)
      = ((if a = 0 then (0 : ℤ) else 1) + (if b = 0 then (0 : ℤ) else 1)
          + (if c = 0 then (0 : ℤ) else 1)) % 2 := by
    decide
  have e : ∀ u v : G,
      (if (if u = x then (1 : ZMod 2) else 0) + (if v = y then (1 : ZMod 2) else 0)
          + (if L u v = t then (1 : ZMod 2) else 0) = 0 then (0 : ℤ) else 1)
        = ((if u = x then (1 : ℤ) else 0) + (if v = y then (1 : ℤ) else 0)
            + (if L u v = t then (1 : ℤ) else 0)) % 2 := by
    intro u v
    rw [g, bit_ind, bit_ind, bit_ind]
  have tw : ∑ u, ∑ v, ((if u = x then (1 : ℤ) else 0) + (if v = y then (1 : ℤ) else 0)
        + (if L u v = t then (1 : ℤ) else 0)) % 2
      = 3 * (Fintype.card G : ℤ) - 6 + 4 * (if L x y = t then 1 else 0) :=
    three_lines_weight L hrow hcol x y t
      (fun u => if u = x then (1 : ℤ) else 0) (fun v => if v = y then (1 : ℤ) else 0)
      (fun s => if s = t then (1 : ℤ) else 0) (fun _ => rfl) (fun _ => rfl)
      (fun _ => rfl)
  have e0 : (if L x y = t then (1 : ℤ) else 0) = 0 := by simp [hne]
  rw [e0] at tw
  change ∑ u, ∑ v,
    (if (if u = x then (1 : ZMod 2) else 0) + (if v = y then (1 : ZMod 2) else 0)
        + (if L u v = t then (1 : ZMod 2) else 0) = 0 then (0 : ℤ) else 1)
    = 3 * (Fintype.card G : ℤ) - 6
  rw [Finset.sum_congr rfl (fun u _ => Finset.sum_congr rfl (fun v _ => e u v))]
  linarith

/-- **Theorem 4.31 for `m = 2`: `d(Hull(C_RCD(2))) = 6`.**  Every word of the
hull has weight `0` or at least `6`, and there is a word of weight `6`. -/
theorem rcd_hull_two_min_distance :
    (∀ w ∈ ((LinearMap.ker (parityMap (G := Fin 2 → ZMod 2) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : Fin 2 → ZMod 2 => u + v))),
      ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 0 ∨
        6 ≤ ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1)) ∧
    ∃ w ∈ ((LinearMap.ker (parityMap (G := Fin 2 → ZMod 2) (ZMod 2))).map
        (wordMap (ZMod 2) (fun u v : Fin 2 → ZMod 2 => u + v))),
      ∑ u, ∑ v, (if w (u, v) = 0 then (0 : ℤ) else 1) = 6 := by
  refine ⟨fun w hw => rcd_hull_weight_two w hw, ?_⟩
  have hne : (fun u v : Fin 2 → ZMod 2 => u + v) 0 0 ≠ (fun _ => 1) := by
    intro h
    have h0 : (0 : ZMod 2) + 0 = 1 := congrFun h 0
    exact absurd h0 (by decide)
  have hc4 : ((Fintype.card (Fin 2 → ZMod 2) : ℕ) : ℤ) = 4 := by
    rw [pi_card]
    norm_num
  have hwt := three_lines_word_weight (fun u v : Fin 2 → ZMod 2 => u + v)
    (fun u => dyadic_row_bijective u) (fun v => dyadic_col_bijective v)
    0 0 (fun _ => 1) hne
  rw [hc4] at hwt
  exact ⟨_, three_lines_mem_hull (fun u v : Fin 2 → ZMod 2 => u + v) 0 0 (fun _ => 1),
    hwt.trans (by norm_num)⟩

/-! ## The binary case -/

/-- Lemma 3.4 over `F_2`. -/
theorem dep_forward_binary (A B C : G → ZMod 2)
    (h : ∀ u v, A u + B v + C (u + v) = 0) :
    (∀ u v, C (u + v) = C u + C v + C 0) ∧
    (∀ u, A u = C u + C 0 + A 0) ∧
    (∀ v, B v = C v + C 0 + B 0) ∧
    C 0 = A 0 + B 0 :=
  dep_forward two_eq_zero_zmod2 A B C h

end IChingGeneral
