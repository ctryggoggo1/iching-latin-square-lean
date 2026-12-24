import IChingGeneral

/-!
# Axiom check

Each line prints the axioms on which one of the main theorems of
`IChingGeneral.lean` depends.  The expected output mentions only `propext`,
`Classical.choice` and `Quot.sound` (some theorems use fewer).  The names
`sorryAx`, `Lean.ofReduceBool` and `Lean.trustCompiler` must not occur.

Run `lake build Axioms`, or open this file in VS Code.
-/

#print axioms IChingGeneral.gram_rank_hull
#print axioms IChingGeneral.code_iff_orth_lines
#print axioms IChingGeneral.latin_iff_net
#print axioms IChingGeneral.latin_of_net
#print axioms IChingGeneral.latin_of_net_unique
#print axioms IChingGeneral.dyadic_row_bijective
#print axioms IChingGeneral.dyadic_col_bijective
#print axioms IChingGeneral.rc_code_finrank
#print axioms IChingGeneral.rc_range_finrank
#print axioms IChingGeneral.rc_dual_min_distance
#print axioms IChingGeneral.rc_dual_min_words
#print axioms IChingGeneral.rc_dual_min_words_card
#print axioms IChingGeneral.depMap_range
#print axioms IChingGeneral.rcd_ker_finrank
#print axioms IChingGeneral.card_le_support
#print axioms IChingGeneral.rcd_code_finrank
#print axioms IChingGeneral.rcd_range_finrank
#print axioms IChingGeneral.rcd_dual_min_distance
#print axioms IChingGeneral.code_min_distance
#print axioms IChingGeneral.rc_aut_set
#print axioms IChingGeneral.rc_aut_card
#print axioms IChingGeneral.rc_code_autSubgroup_card
#print axioms IChingGeneral.rcMulEquiv
#print axioms IChingGeneral.rcCodeMulEquiv
#print axioms IChingGeneral.form_mem_range
#print axioms IChingGeneral.rcd_aut_iff_two_le
#print axioms IChingGeneral.rcd_code_autSubgroup_card_two_le
#print axioms IChingGeneral.rcdMulEquiv
#print axioms IChingGeneral.rcdCodeMulEquiv
#print axioms IChingGeneral.addAut_card
#print axioms IChingGeneral.rcd_aut_order
#print axioms IChingGeneral.autSubgroup_ker_eq_range
#print axioms IChingGeneral.autSubgroup_code_eq
#print axioms IChingGeneral.rc_hull_dim
#print axioms IChingGeneral.rcd_hull_dim
#print axioms IChingGeneral.moorhouse_rank_two
#print axioms IChingGeneral.loopHom_pow_dvd
#print axioms IChingGeneral.loop_iso_of_hom_dim
#print axioms IChingGeneral.loopHom_finrank_of_iso
#print axioms IChingGeneral.loop_code_dim
#print axioms IChingGeneral.isotopy_code_finrank
#print axioms IChingGeneral.latin_code_dim_le
#print axioms IChingGeneral.latin_cor46
#print axioms IChingGeneral.weight_four_iff
#print axioms IChingGeneral.weight_four_card
#print axioms IChingGeneral.dyadic_weight_four_card
#print axioms IChingGeneral.ordered_intercalates_le
#print axioms IChingGeneral.prop417_iff
#print axioms IChingGeneral.prop417_card_iff
#print axioms IChingGeneral.weight_formula
#print axioms IChingGeneral.row_even_of_missing_row
#print axioms IChingGeneral.lstar_weight_four
#print axioms IChingGeneral.lstar_word_mem_hull
#print axioms IChingGeneral.rcd_dual_weight_q_two_le
#print axioms IChingGeneral.rcd_dual_min_words_two_le
#print axioms IChingGeneral.rcd_dual_min_words_card_two_le
#print axioms IChingGeneral.walsh_weight
#print axioms IChingGeneral.walsh_triple
#print axioms IChingGeneral.walsh_parseval
#print axioms IChingGeneral.pm_sum_bound
#print axioms IChingGeneral.hull_finrank
#print axioms IChingGeneral.loop_hull_dim
#print axioms IChingGeneral.lemma429
#print axioms IChingGeneral.hull_iff_parity_zero
#print axioms IChingGeneral.two_rows_weight
#print axioms IChingGeneral.three_lines_weight
#print axioms IChingGeneral.rcd_hull_weight_two
#print axioms IChingGeneral.rcd_hull_min_distance
#print axioms IChingGeneral.rcd_hull_min_words
#print axioms IChingGeneral.rcd_hull_min_words_card
#print axioms IChingGeneral.H2_le_hull
#print axioms IChingGeneral.hull_eq_H2_sup
#print axioms IChingGeneral.hull_finrank_H2_mod_four
#print axioms IChingGeneral.thm434_mod_four_two
#print axioms IChingGeneral.latin_hull_eq_H2_iff
#print axioms IChingGeneral.H2_dim_mod_four
#print axioms IChingGeneral.isotopy_H2_finrank
#print axioms IChingGeneral.latin_H2_dim_mod_four_two
#print axioms IChingGeneral.iching_code_dim
#print axioms IChingGeneral.iching_dual_dim
#print axioms IChingGeneral.iching_hull_dim
#print axioms IChingGeneral.iching_dual_min_words_card
#print axioms IChingGeneral.iching_hull_min_words_card
#print axioms IChingGeneral.iching_weight_four_card
#print axioms IChingGeneral.iching_aut_order
#print axioms IChingGeneral.iching_rc_aut_order
#print axioms IChingGeneral.rc_code_min_distance
#print axioms IChingGeneral.rc_code_weight_four
#print axioms IChingGeneral.weight_ge_of_rows
#print axioms IChingGeneral.dual_light_mem_hull
#print axioms IChingGeneral.hull_le_dual
#print axioms IChingGeneral.hull_le_code
#print axioms IChingGeneral.dual_light_mem_code
#print axioms IChingGeneral.dual_min_distance_ge_four
#print axioms IChingGeneral.code_weight_even
#print axioms IChingGeneral.code_weight_four_iff_intercalate
#print axioms IChingGeneral.code_weight_ge_six
#print axioms IChingGeneral.lstar_dual_min_distance
#print axioms IChingGeneral.three_lines_mem_hull
#print axioms IChingGeneral.three_lines_word_weight
#print axioms IChingGeneral.rcd_hull_two_min_distance
