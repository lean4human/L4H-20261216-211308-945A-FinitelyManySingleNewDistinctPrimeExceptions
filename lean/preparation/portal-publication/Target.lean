import Mathlib

-- Prime factor counts adapted from Formal Conjectures, ErdosProblems/889.lean.
-- Copyright 2025 The Formal Conjectures Authors.
-- SPDX-License-Identifier: Apache-2.0

def wishpool_target_prop : Prop :=
  let v (n k : ℕ) : ℕ :=
    ((n + k).primeFactors.filter (fun p => k < p)).card
  let vTail (l n : ℕ) : ℕ∞ := ⨆ k ≥ l, (v n k : ℕ∞)
  {n : ℕ | 0 < n ∧ vTail 1 n = 1}.Finite
