# Ben Green's Open Problem 16: Schoen–Sisask Upper Bound (Lean 4)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24642423.svg)](https://doi.org/10.5281/zenodo.24642423)

A complete, sorry-free Lean 4 / Mathlib formalization proving the **Schoen–Sisask (2016) upper bound** for Ben Green's Open Problem 16 (`Green16.green_16_upper_bound`):

> Let $f(N)$ be the maximum size of a subset $A \subseteq \{1, \dots, N\}$ with no solution to
> $$x + 3y = 2z + 2w$$
> in pairwise distinct elements $x, y, z, w \in A$. Then there exists an absolute constant $c > 0$ such that
> $$f(N) \ll N \cdot \exp\!\left(-c (\log N)^{1/7}\right).$$

> **Scope & Prior Work:** This repository proves **only the Schoen–Sisask upper bound** `Green16.green_16_upper_bound`; it does not resolve the open sharp asymptotic problem `green_16` or Yufei Zhao's open question `zhao_question`. We also note for provenance that an earlier independent 5,278-line Lean 4 proof was merged into Open Math Agents by Pedro Bessa (`@nijv`, commit `1a15755e37`, 2026-11-27); this 3,637-line proof was developed independently from scratch and submitted under Open Math Agents' shortest-proof rule ([PR #30742](https://github.com/lefttosolve2/open-math-agents/pull/30742), `check-proof: SUCCESS`).

## Target Statement (`Challenge.lean`)

Matches `google-deepmind/formal-conjectures` (`FormalConjectures/GreensOpenProblems/16.lean` at commit `f606af160664c5a10952e9a957b100a1cd45bbeb`) verbatim in both namespace and type (expanding the `FormalConjecturesForMathlib` notation `g ≪ f` directly to its definition `Asymptotics.IsBigO Filter.atTop (g : ℕ → ℝ) (f : ℕ → ℝ)`):

```lean
namespace Green16

def SolutionFree (A : Finset ℕ) : Prop :=
  ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, ∀ w ∈ A,
    [x, y, z, w].Nodup →
    x + 3 * y ≠ 2 * z + 2 * w

noncomputable def f (N : ℕ) : ℕ :=
  sSup {k : ℕ | ∃ A : Finset ℕ, A ⊆ Icc 1 N ∧ SolutionFree A ∧ A.card = k}

theorem green_16_upper_bound :
    ∃ c > (0 : ℝ),
      Asymptotics.IsBigO Filter.atTop (fun N : ℕ ↦ (f N : ℝ))
        (fun N : ℕ ↦ (N : ℝ) * exp (-c * (log N) ^ (1 / 7 : ℝ))) := by
  sorry

end Green16
```

## Proof Architecture (`GreenOpenProblem16/Proof.lean`)

1. **Bohr sets in $\mathbb{Z}/p\mathbb{Z}$:** cardinality lower bounds, doubling bounds, dilations, and regular radii.
2. **Croot–Sisask almost-periodicity:** proved via exponential moments and upgraded to $L^\infty$ almost-periodicity.
3. **Fourier analysis & Local Chang's Lemma:** Riesz product argument yielding structured large-spectrum subsets relative to Bohr sets.
4. **Density increment & iteration:** large/small sumset dichotomy on Bohr sets with iterated density increment.
5. **Transfer & final numerics:** embeds $\{1, \dots, N\}$ into $\mathbb{Z}/p\mathbb{Z}$ and concludes $f(N) \ll N \exp(-c (\log N)^{1/7})$.

## Verification

- **Toolchain:** `leanprover/lean4:v4.35.0-rc2` / `mathlib4` `v4.35.0-rc2`
- **Build & kernel check:**
  ```bash
  lake build Challenge GreenOpenProblem16 Solution
  lake env leanchecker Solution
  ```
- **Axioms:** `[propext, Classical.choice, Quot.sound]` only (0 `sorry`, 0 `native_decide`, 0 custom axioms).
- **OMA Provenance:** [`lefttosolve2/open-math-agents#30742`](https://github.com/lefttosolve2/open-math-agents/pull/30742) (`check-proof` `SUCCESS`).

## License & Attribution

- Licensed under the **Apache License 2.0** (`LICENSE`).
- Upstream statement definitions: Copyright 2026 The Formal Conjectures Authors (Apache-2.0).
- Independent proof formalization & packaging: Copyright 2026 Eonwoo Yoo (`@yooeonwoo`), developed with AI assistance (Claude Fable 5.2, Gemini 4 Neon).
