/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.RingTheory.AdicCompletion.Basic
public import Mathlib.RingTheory.KrullDimension.Zero
public import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
public import Mathlib.RingTheory.Regular.RegularSequence

@[expose] public section

/-!
# The Small Cohen-Macaulay Modules Conjecture in Dimension at Most Two

Let $(R, \mathfrak m)$ be a complete Noetherian local ring of Krull dimension $\dim R \le 2$.
A *system of parameters* of $R$ is a list of $\dim R$ elements generating an ideal whose radical
is $\mathfrak m$. A *small Cohen-Macaulay module* (maximal Cohen-Macaulay module) is a finitely
generated $R$-module $M$ on which some system of parameters of $R$ is a regular sequence.

This file reproduces `IsLocalRing.IsSystemOfParameters`, `Module.IsSmallCohenMacaulay`, and
`SmallCohenMacaulayModules.exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two` verbatim in
namespace and type from `google-deepmind/formal-conjectures`
(`FormalConjecturesForMathlib/RingTheory/SystemOfParameters.lean`,
`FormalConjecturesForMathlib/RingTheory/CohenMacaulayModule.lean`, and
`FormalConjectures/Wikipedia/SmallCohenMacaulayModules.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- M. Hochster, *Homological conjectures and lim Cohen-Macaulay sequences*, in Homological and
  Computational Methods in Commutative Algebra, Springer INdAM Ser. 20 (2017).
- M. Hochster, *Topics in the homological theory of modules over commutative rings*, CBMS Reg.
  Conf. Ser. Math. 24, Amer. Math. Soc. (1975).
- Wikipedia, *Homological conjectures in commutative algebra*, Conjecture 14.
-/

namespace IsLocalRing

variable (R : Type*) [CommRing R] [IsLocalRing R]

/-- A *system of parameters* of a local ring `R` is a list of `ringKrullDim R` elements of `R`
generating an ideal whose radical is the maximal ideal. -/
structure IsSystemOfParameters (rs : List R) : Prop where
  /-- A system of parameters has `ringKrullDim R` elements. -/
  length_eq : (rs.length : WithBot ℕ∞) = ringKrullDim R
  /-- A system of parameters generates an ideal with radical the maximal ideal. -/
  radical_eq : (Ideal.ofList rs).radical = maximalIdeal R

end IsLocalRing

namespace Module

open IsLocalRing

variable (R : Type*) [CommRing R] [IsLocalRing R]
variable (M : Type*) [AddCommGroup M] [Module R M]

/-- A *small Cohen-Macaulay module* over a local ring `R` is a finitely generated `R`-module `M`,
necessarily nonzero, such that some system of parameters of `R` is a regular sequence on `M`. -/
structure IsSmallCohenMacaulay : Prop where
  /-- A small Cohen-Macaulay module is finitely generated. -/
  finite : Module.Finite R M
  /-- Some system of parameters of `R` is a regular sequence on `M`. -/
  exists_isRegular : ∃ rs, IsSystemOfParameters R rs ∧ RingTheory.Sequence.IsRegular M rs

end Module

open IsLocalRing Module

namespace SmallCohenMacaulayModules

universe u

variable (R : Type u) [CommRing R] [IsNoetherianRing R] [IsLocalRing R]

/-- The conjecture holds in dimension at most $2$. -/
theorem exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two
    [IsAdicComplete (maximalIdeal R) R] (hR : ringKrullDim R ≤ 2) :
    ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module R M), IsSmallCohenMacaulay R M := by
  sorry

end SmallCohenMacaulayModules
