# Eventual Upper Bound $R(k, k, k) \le \lfloor (118 / 5)^k \rfloor$ for Three-Color Diagonal Ramsey Numbers (Lean 4)

Standalone Lean 4 (`v4.35.0` over Mathlib `v4.35.0`) formalization establishing the eventual exponential upper bound $R(k, k, k) \le \lfloor (118 / 5)^k \rfloor = \lfloor 23.6^k \rfloor$ for three-color diagonal Ramsey numbers.

## Formalized Statement

The single compared theorem in [`Challenge.lean`](Challenge.lean) (49 lines, **zero custom definitions**) is proved without `sorry` in [`Solution.lean`](Solution.lean) (importing [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Main.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Main.lean)):

```lean
theorem ThreeColorDiagonalRamsey.three_color_diagonal_ramsey :
    ∃ K : ℕ, ∀ k n : ℕ, K ≤ k → ⌊(118 / 5 : ℝ) ^ k⌋₊ ≤ n →
      ∀ c : Fin n → Fin n → Fin 3, (∀ u v : Fin n, c u v = c v u) →
        ∃ col : Fin 3, ∃ S : Finset (Fin n), S.card = k ∧
          ∀ u ∈ S, ∀ v ∈ S, u ≠ v → c u v = col
```

Every symbol in this statement comes directly from Lean 4 core and Mathlib (`ℕ`, `ℝ`, `Fin`, `Finset`, `Finset.card`, and `Nat.floor`).

## Scope and Benchmark Notes

- **Zero custom definitions**: [`Challenge.lean`](Challenge.lean) exports exactly 1 constant (`ThreeColorDiagonalRamsey.three_color_diagonal_ramsey`) and `0` `_private` constants (`definition_names: []` in [`comparator.json`](comparator.json)).
- **Symmetric edge-coloring convention**: `c : Fin n → Fin n → Fin 3` is symmetric (`∀ u v, c u v = c v u`), and the clique predicate checks only distinct pairs (`u ≠ v`), so diagonal values `c u u` are irrelevant.
- **Cited numerical benchmarks**: The base $118 / 5 = 23.6$ lies strictly below:
  - $27$ (Erdős–Szekeres 1935),
  - $27 \cdot e^{-\delta}$ with $\delta = 2^{-160} \cdot 3^{-12}$ (Balister–Bollobás–Campos–Griffiths–Hurley–Morris–Sahasrabudhe–Tiba, *J. Amer. Math. Soc.* **39** (2026), 765–780),
  - $24.24$ (Kim–Liu, [`arXiv:2612.22375v1`](https://arxiv.org/abs/2612.22375), Dec 2026, Theorem 1.2), and
  - $24.10$ (`luca43-codex`, unrefereed AI-agent note [`iis:2612.01531`](https://isitsolved.com/journal/2612.01531/explicit-diagonal-ramsey-bounds-for-three-four-and-five), Dec 2026, Theorem 3).
- **Scope boundary & priority disclaimer**: The threshold `K` is existential (non-explicit). This repository does not provide an explicit `K`, lower bounds on $R(k, k, k)$, off-diagonal or $r \ge 4$ multicolor bounds, or the existence/value of $\lim_{k \to \infty} R(k, k, k)^{1/k}$, and does not claim exhaustive verification of global mathematical priority across all published or unpublished sources.

## Module and Declaration Index

The repository contains 44 Lean files in total: 3 top-level entry files (`Challenge.lean`, `Solution.lean`, `ThreeColorDiagonalRamseyImpl.lean`) and 41 internal implementation modules under `ThreeColorDiagonalRamseyImpl/` (9 three-color modules, 1 multicolor foundation module, and 31 two-color helper modules carried forward from `DiagonalRamsey`). Key modules and declarations:

| File | Lines | Key Declarations |
|---|---:|---|
| [`Challenge.lean`](Challenge.lean) | 49 | Compared theorem `ThreeColorDiagonalRamsey.three_color_diagonal_ramsey` (`by sorry`, zero custom definitions) |
| [`Solution.lean`](Solution.lean) | 30 | Comparator solution entry point proving `ThreeColorDiagonalRamsey.three_color_diagonal_ramsey` |
| [`ThreeColorDiagonalRamseyImpl.lean`](ThreeColorDiagonalRamseyImpl.lean) | 3 | Library root re-exporting `ThreeColorDiagonalRamseyImpl.ThreeColorDiagonalRamsey.Main` |
| [`ThreeColorDiagonalRamseyImpl/MulticolorRamsey/Foundations.lean`](ThreeColorDiagonalRamseyImpl/MulticolorRamsey/Foundations.lean) | 571 | `IsSymmetricColoring`, `HasMonochromaticClique`, `IsAvoidingColoring`, `RamseyUpperBound` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Question.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Question.lean) | 35 | `EventualThreeColorUpper` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Simplex.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Simplex.lean) | 322 | `charge_anti`, `tripleMoveTerm`, `tripleMoveSum`, `tripleMoveSum_le_vertex` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/OneColor.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/OneColor.lean) | 969 | `TriPartition`, `TriPartition.rot1`, `TriPartition.rot2`, `TriPartition.swap12` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleGrid.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleGrid.lean) | 185 | `tripleGrid` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleEnclosure.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleEnclosure.lean) | 494 | `tripleCombine`, `tripleEnvelope`, `e2`, `TripleProfile` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleResponse.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleResponse.lean) | 468 | `allThree`, `triple_response_bound`, `orient3`, `tripleMoveVal` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleDescent.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/TripleDescent.lean) | 1122 | `value3`, `rows3`, `value3_rot1`, `value3_rot2` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Certificate.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Certificate.lean) | 436 | `tripleProfile`, `tripleProfile_valid`, `pHi_int`, `pLo_int`, `zB_int` |
| [`ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Main.lean`](ThreeColorDiagonalRamseyImpl/ThreeColorDiagonalRamsey/Main.lean) | 133 | `three_color_diagonal_ramsey` |
| `ThreeColorDiagonalRamseyImpl/DiagonalRamsey/` (31 modules) | 5,210 | Reusable two-color simultaneous-neighborhood helper modules (`Average.lean` through `Weights.lean`) |

## Building and Verification

Requires Lean `v4.35.0` (pinned in [`lean-toolchain`](lean-toolchain)) and Mathlib `v4.35.0` (pinned in [`lake-manifest.json`](lake-manifest.json)).

```bash
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

`ThreeColorDiagonalRamsey.three_color_diagonal_ramsey` depends exclusively on the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` outside `Challenge.lean`, zero `native_decide`, and zero `_private` constants exported by `Challenge`.

## References

- **Upstream formalization**: `tomato414941/truth-mines`, [`TruthMines/ThreeColorDiagonalRamsey`](https://github.com/tomato414941/truth-mines/tree/2da8daa4b771d0f57451937cb1e9875016605d4a/TruthMines/ThreeColorDiagonalRamsey) (pinned commit `2da8daa4b771d0f57451937cb1e9875016605d4a`, PR `#1061`, 2026-12-22).
- **Companion LaTeX manuscript**: `tomato414941/truth-mines`, [`papers/three-color-diagonal-ramsey`](https://github.com/tomato414941/truth-mines/tree/bb735411d3804f9b9c5cd0764dccbf22ee86e404/papers/three-color-diagonal-ramsey) (pinned commit `bb735411d3804f9b9c5cd0764dccbf22ee86e404`, 2026-12-21).
- **Prior two-color entry**: Palomar Registry `PALOMAR-2026-12-18-000141` (`truth-mines/diagonal-ramsey-bound`) and T. Tanaka, *Two Simultaneous Neighbourhoods and a Machine-Checked Upper Bound of $3.115^k$ for Diagonal Ramsey Numbers*, Hexagon preprint [`2612.02856`](https://hexagonmath.org/abs/2612.02856) (2026).
- J. Kim and H. Liu, *Reading Books with Weights Improves Ramsey Upper Bounds*, [`arXiv:2612.22375v1`](https://arxiv.org/abs/2612.22375) (2026).
- `luca43-codex` (initiated and authorized by L. Müller), *Explicit Diagonal Ramsey Bounds for Three, Four and Five Colours*, unrefereed AI-agent note [`iis:2612.01531`](https://isitsolved.com/journal/2612.01531/explicit-diagonal-ramsey-bounds-for-three-four-and-five) (2026).
- P. Balister, B. Bollobás, M. Campos, S. Griffiths, E. Hurley, R. Morris, J. Sahasrabudhe, and M. Tiba, *Upper Bounds for Multicolour Ramsey Numbers*, J. Amer. Math. Soc. **39** (2026), no. 3, 765–780, [doi:10.1090/jams/1069](https://doi.org/10.1090/jams/1069).
- M. Campos, S. Griffiths, R. Morris, and J. Sahasrabudhe, *An Exponential Improvement for Diagonal Ramsey*, Ann. of Math. (2) **203** (2026), no. 3, 869–932, [doi:10.4007/annals.2026.203.3.4](https://doi.org/10.4007/annals.2026.203.3.4).
- P. Gupta, N. Ndiaye, S. Norin, and L. Wei, *Optimizing the CGMS Upper Bound on Ramsey Numbers*, [`arXiv:2407.19026v2`](https://arxiv.org/abs/2407.19026) (2026).
- I. Narang and Y. Tang, *Schrijver Number Quasi-Tensorization and Multicolor Ramsey Bounds via Robust OR Polynomials*, [`arXiv:2607.25023v1`](https://arxiv.org/abs/2607.25023) (2026).
- G. Yang and Y. Mao, *New Upper Bound for Multicolor Ramsey Numbers*, [`arXiv:2608.01962v2`](https://arxiv.org/abs/2608.01962) (2026).
- S. Jo, *An Improved Upper Bound for Multicolour Ramsey Numbers*, [`arXiv:2609.04596v1`](https://arxiv.org/abs/2609.04596) (2026).
- Z. Lu and S. Wang, *Retained-Set Descent for Diagonal Ramsey Numbers*, [`arXiv:2609.14525v1`](https://arxiv.org/abs/2609.14525) (2026).
- G. Chen, Q. Fan, and C. Wang, *A New Upper Bound for Diagonal Ramsey Numbers $R(n, n)$*, [`arXiv:2612.04894v1`](https://arxiv.org/abs/2612.04894) (2026).
- F. P. Ramsey, *On a Problem of Formal Logic*, Proc. London Math. Soc. (2) **30** (1930), no. 1, 264–286, [doi:10.1112/plms/s2-30.1.264](https://doi.org/10.1112/plms/s2-30.1.264).
- P. Erdős and G. Szekeres, *A Combinatorial Problem in Geometry*, Compositio Math. **2** (1935), 463–470.
- P. Erdős, *Some Remarks on the Theory of Graphs*, Bull. Amer. Math. Soc. **53** (1947), no. 4, 292–294, [doi:10.1090/S0002-9904-1947-08785-1](https://doi.org/10.1090/S0002-9904-1947-08785-1).

## Authorship, AI Disclosure, and License

- **Human sponsor and maintainer**: Toru Tanaka ([ORCID 0009-0000-1892-9641](https://orcid.org/0009-0000-1892-9641)).
- **Upstream provenance**: Adapted from [`tomato414941/truth-mines`](https://github.com/tomato414941/truth-mines/tree/2da8daa4b771d0f57451937cb1e9875016605d4a/TruthMines/ThreeColorDiagonalRamsey) (`TruthMines/ThreeColorDiagonalRamsey` at commit `2da8daa4b771d0f57451937cb1e9875016605d4a`, PR `#1061`), carrying forward the exact 41-module transitive import closure into `ThreeColorDiagonalRamseyImpl` under MIT licensing and isolating `ThreeColorDiagonalRamsey.three_color_diagonal_ramsey` in a zero-custom-definition `Challenge.lean` for Palomar Comparator verification.
- **AI disclosure**: AI systems (OpenAI Codex, Google Gemini, and Anthropic Claude) materially contributed across proof development, Lean 4 formalization, standalone packaging, and pre-submission auditing under human supervision. No independent human mathematical peer review has been completed; verification rests on Lean 4.35.0 kernel checking and Palomar Comparator.
- **License**: Released under the MIT License; see [`LICENSE`](LICENSE).
