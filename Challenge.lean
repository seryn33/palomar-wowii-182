/-
Copyright 2025-2026 The Formal Conjectures Authors.
Copyright 2026 Samuel De Queiroz (Prompt ID)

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

public import Mathlib

/-!
# Graph invariants for Written on the Wall II, Conjecture 182

The Formal Conjectures Authors, Apache License 2.0. Excerpts from
`google-deepmind/formal-conjectures`, reference revision `e7cc25ef7907e85531f9d50f775cf9f341359c46`,
under `FormalConjecturesForMathlib/Combinatorics/SimpleGraph/`
(SpanningTree.lean and Induced.lean). The declarations are grouped here over Mathlib.
The square is restated from the adjacency equation in `SquareMetric.one_step`
and `SquareMetric.expand` of `WOWII182_183.lean`.
The eccentricity condition is the one unfolded in `SquareMetric.per_bound`.
-/

@[expose] public section

namespace SimpleGraph

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- `Ls G` is the maximum number of leaves over all spanning trees of `G`.
It is defined to be `0` when `G` is not connected. -/
noncomputable def Ls (G : SimpleGraph α) [DecidableRel G.Adj] : ℝ :=
  open scoped Classical in
  letI spanningTrees := { T : Subgraph G | T.IsSpanning ∧ IsTree T.coe }
  letI leaves (T : Subgraph G) := T.verts.toFinset.filter (fun v => T.degree v = 1)
  letI num_leaves (T : Subgraph G) := (leaves T).card
  sSup (Set.image (fun T => (num_leaves T : ℝ)) spanningTrees)

/-- `largestInducedBipartiteSubgraphSize G` is the size of a largest induced
bipartite subgraph of `G`. -/
noncomputable def largestInducedBipartiteSubgraphSize (G : SimpleGraph α) : ℕ :=
  sSup { n | ∃ s : Finset α, (G.induce s).IsBipartite ∧ s.card = n }

/-- `b G` is the number of vertices of a largest induced bipartite subgraph of `G`.
Returned as a real number. -/
noncomputable def b (G : SimpleGraph α) : ℝ :=
  (largestInducedBipartiteSubgraphSize G : ℝ)

/-- The square joins distinct vertices whose distance in `G` is at most two. -/
def graphSquare (G : SimpleGraph α) : SimpleGraph α where
  Adj u v := u ≠ v ∧ G.edist u v ≤ 2
  symm := ⟨fun _ _ h => ⟨h.1.symm, by rw [edist_comm]; exact h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

/-- The vertices of `G` whose eccentricity equals the diameter. -/
def maxEccentricityVertices (G : SimpleGraph α) : Set α :=
  {v | G.eccent v = G.ediam}

end SimpleGraph

/-!
# Advertised statement

The theorem and its binders follow `FormalConjectures/WrittenOnTheWallII/GraphConjecture182.lean`,
formal-conjectures PR #10718 at `0e457fdf7244d0b3bf7be51be876ac8a8db214c5`.
The category attribute belongs to the source repository and is omitted here.
-/

namespace WrittenOnTheWallII.GraphConjecture182

open SimpleGraph

open scoped Classical in
/--
WOWII [Conjecture 182](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)

For a simple connected graph $G$ on at least two vertices,
$$L_s(G) + b(G) \ge \Delta(B(G^2)) + \mathrm{diam}(G),$$
where $L_s(G)$ is the maximum number of leaves of a spanning tree, $b(G)$ is the order of a
largest induced bipartite subgraph, $G^2$ is the square of $G$, $B(G^2)$ is the set of vertices
of maximum eccentricity in $G^2$, and $\Delta(B(G^2))$ is the largest degree in $G^2$ of a vertex
of $B(G^2)$.
-/
theorem conjecture182 {α : Type*} [Fintype α] [DecidableEq α] [Nontrivial α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (hG : G.Connected) :
    let H := graphSquare G
    let B := Finset.univ.filter fun v => v ∈ H.maxEccentricityVertices
    ((B.sup fun v => H.degree v : ℕ) : ℝ) + G.diam ≤ Ls G + b G := by
  sorry

end WrittenOnTheWallII.GraphConjecture182
