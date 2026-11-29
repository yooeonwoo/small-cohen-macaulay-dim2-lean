# Small Cohen–Macaulay Modules in Dimension at Most Two in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642436.svg)](https://doi.org/10.5281/zenodo.24642436)

A complete, sorry-free, universe-polymorphic Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization proving the small (maximal) Cohen–Macaulay modules conjecture in Krull dimension at most 2:

> **Theorem (`SmallCohenMacaulayModules.exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two`).**
> Every complete Noetherian local ring $(R, \mathfrak{m})$ with $\dim R \le 2$ admits a finitely generated $R$-module $M$ (in the same universe as $R$) on which some system of parameters of $R$ is a regular sequence.

## Exact Upstream Correspondence

`Challenge.lean` reproduces `IsLocalRing.IsSystemOfParameters`, `Module.IsSmallCohenMacaulay`, and `SmallCohenMacaulayModules.exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/Wikipedia/SmallCohenMacaulayModules.lean).

## Proof Architecture (`SmallCohenMacaulayDim2/Proof.lean`, 467 lines)

1. **System of Parameters & Dimension $\le 1$:** Constructs a system of parameters via `Ideal.exists_finset_card_eq_height_of_isNoetherianRing`. For $\dim R = 0$, $R$ itself works; for $\dim R = 1$, $R / P$ for any minimal prime $P$ works.
2. **Reduction to a Complete 2-Dimensional Local Domain:** Selects a minimal prime $P$ preserving Krull dimension (`A := R ⧸ P`), establishes $\mathfrak{m}_A$-adic completeness of the quotient via Artin–Rees, and maps the system of parameters $[x, y]$ of $R$ to a system of parameters of $A$.
3. **Saturated Powers, Chevalley's Lemma, and Artin–Rees:** Defines the descending chain of saturated ideals $D_n = (x^n) : y^\infty$ in $A$. Localizing at a prime containing $x$ and avoiding $y$ shows $\bigcap_n D_n = 0$. Chevalley's lemma for complete Noetherian local rings puts $D_n$ inside any prescribed power $\mathfrak{m}_A^k$, and Artin–Rees gives $\mathfrak{m}_A^k \cap D_1 \subseteq (x)$, yielding $D_{n+1} \subseteq (x)$. Cancellation then shows $[x, y]$ is a regular sequence on the finitely generated ideal $D_n$, which restricts to a small Cohen–Macaulay $R$-module.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **OMA submission:** [`lefttosolve2/open-math-agents#39100`](https://github.com/lefttosolve2/open-math-agents/pull/39100) (commit `922d69239`, 467 lines)
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- M. Hochster, *Topics in the homological theory of modules over commutative rings*, CBMS Reg. Conf. Ser. Math. **24**, Amer. Math. Soc. (1975).
- M. Hochster, *Homological conjectures and lim Cohen–Macaulay sequences*, Springer INdAM Ser. **20** (2017).
- C. Chevalley, *On the notion of a ring of quotients of a prime ideal*, Bull. Amer. Math. Soc. **50** (1944), 93–97.

## License

Apache-2.0 (see `LICENSE`).
