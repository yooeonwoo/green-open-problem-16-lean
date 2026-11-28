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

public import GreenOpenProblem16

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of `Green16.green_16_upper_bound` matching
`Challenge.lean` verbatim and using only the three standard Lean axioms
(`propext`, `Quot.sound`, `Classical.choice`).
-/

open Real Filter

namespace Green16

theorem green_16_upper_bound :
    ∃ c > (0 : ℝ),
      Asymptotics.IsBigO Filter.atTop (fun N : ℕ ↦ (f N : ℝ))
        (fun N : ℕ ↦ (N : ℝ) * exp (-c * (log N) ^ (1 / 7 : ℝ))) :=
  GreenOpenProblem16.green_16_upper_bound_proved

end Green16
