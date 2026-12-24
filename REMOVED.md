# Statements removed from the development file

`IChingGeneral.lean` is the development file `IChingGeneral_v88.lean` with 35
declarations removed. Each of them had been superseded by a stronger statement
that is still in the file, and none of them was used by any other declaration.
Outside comments, the two files differ only by deleted lines.

| Removed | What it was | Superseded by |
| --- | --- | --- |
| `cor_dimCL` | Corollary 4.5 as arithmetic, Moorhouse's theorem as a hypothesis | `loop_code_dim` |
| `cor_extremal` | Corollary 4.6 as arithmetic, Moorhouse's theorem as a hypothesis | `latin_code_dim_le`, `latin_cor46` |
| `thm_hull_dim` | Theorem 4.27 as arithmetic, Moorhouse's theorem as a hypothesis | `hull_finrank`, `loop_hull_dim` |
| `dyadic_dims` | Theorems 3.6 and 3.11 as arithmetic | `rcd_code_finrank`, `rcd_range_finrank`, `rcd_hull_dim` |
| `rank_increments` | Equation (1) as arithmetic | `rc_range_finrank`, `moorhouse_rank_two` |
| `half_odd_iff` | arithmetic of Theorem 4.34, Step 2 | `thm434_mod_four_two` |
| `cor_dimH2` | Corollary 4.35 as arithmetic | `latin_H2_dim_mod_four_two`, `H2_dim_mod_four` |
| `weight_formula_two_lines` | the weight 2q as an instance of the weight formula | `two_rows_weight` |
| `aut_order_rcd_m3`, `aut_order_rc_m3` | the two group orders for m = 3 as numerals | `iching_aut_order`, `iching_rc_aut_order` |
| `rcd_aut_classes`, `rcd_aut_form`, `rcd_aut_iff`, `rcd_aut_set`, `rcd_aut_card`, `rcd_autSubgroup_eq`, `rcd_autSubgroup_card`, `rcd_code_autSubgroup_card` | Theorem 3.10 and Corollary 4.26 for m ≥ 3 | the theorems of the same names with the suffix `_two_le` (m ≥ 2) |
| `prodChar`, `prodChar_mul`, `prodChar_col`, `prodChar_row`, `prodChar_pm`, `zmod2Char_row` | character tables of products | `piChar` and its lemmas (every m) |
| `ichingChar`, `ichingChar_pm`, `iching_char_mul`, `iching_char_col`, `iching_char_row`, `iching_parseval`, `iching_triple`, `iching_three_characters`, `iching_card`, `iching_add_self`, `iching_weight_eight` | Lemma 4.25 and Theorem 4.24 for the group (Z/2)^3 only | `walsh_parseval`, `walsh_triple` with `piChar`; `rcd_dual_min_words_two_le`; `iching_dual_min_words_card` |
