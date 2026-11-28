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

public import SmallCohenMacaulayDim2

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of
`SmallCohenMacaulayModules.exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two` matching
`Challenge.lean` verbatim and using only the three standard Lean axioms (`propext`, `Quot.sound`,
`Classical.choice`).
-/

open IsLocalRing Module

namespace SmallCohenMacaulayModules

universe u

variable (R : Type u) [CommRing R] [IsNoetherianRing R] [IsLocalRing R]

theorem exists_isSmallCohenMacaulay.variants.ringKrullDim_le_two
    [IsAdicComplete (maximalIdeal R) R] (hR : ringKrullDim R ≤ 2) :
    ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module R M), IsSmallCohenMacaulay R M :=
  SmallCohenMacaulayDim2.exists_isSmallCohenMacaulay_dim_le_two_proved R hR

end SmallCohenMacaulayModules
