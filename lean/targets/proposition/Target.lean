import Mathlib

/-
Adapted from Erdos583.erdos_583 and its edge decomposition definition
in Formal Conjectures at 9bc65daced6ad17f08f3fada894af359ce75c38b.
The path subgraph and decomposition predicates are inlined for Mathlib.

Copyright 2026 The Formal Conjectures Authors.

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

/-- Gallai's path decomposition conjecture for finite connected simple graphs. -/
universe u

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] (G : SimpleGraph V), G.Connected →
    ∃ D : Finset G.Subgraph,
      (∀ H ∈ D, ∃ (v w : V) (p : G.Walk v w), p.IsPath ∧ H = p.toSubgraph) ∧
      (Set.PairwiseDisjoint (D : Set G.Subgraph) (fun H ↦ H.edgeSet) ∧
        (⋃ H ∈ D, H.edgeSet) = G.edgeSet) ∧
      D.card ≤ ⌈(Fintype.card V : ℚ) / 2⌉₊
