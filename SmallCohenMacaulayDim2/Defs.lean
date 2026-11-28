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

namespace IsLocalRing

variable (R : Type*) [CommRing R] [IsLocalRing R]

/-- A *system of parameters* of a local ring `R` is a list of `ringKrullDim R` elements of `R`
generating an ideal whose radical is the maximal ideal. -/
structure IsSystemOfParameters (rs : List R) : Prop where
  /-- A system of parameters has `ringKrullDim R` elements. -/
  length_eq : (rs.length : WithBot ℕ∞) = ringKrullDim R
  /-- A system of parameters generates an ideal with radical the maximal ideal. -/
  radical_eq : (Ideal.ofList rs).radical = maximalIdeal R

variable {R}

/-- The elements of a system of parameters lie in the maximal ideal. -/
theorem IsSystemOfParameters.mem_maximalIdeal {rs : List R} (h : IsSystemOfParameters R rs)
    {r : R} (hr : r ∈ rs) : r ∈ maximalIdeal R :=
  h.radical_eq ▸ Ideal.le_radical (Ideal.subset_span hr)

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
