# WOWII 182 — Peripheral degrees in the square and diameter in the original graph

Let $G$ be a finite connected simple graph on at least two vertices. Write $L_s(G)$ for the
maximum number of leaves of a spanning tree and $b(G)$ for the largest order of an induced
bipartite subgraph. We prove

$$
L_s(G)+b(G)\ \ge\ \max_{v\in B(G^2)}\deg_{G^2}(v)+\operatorname{diam}(G).
$$

The square $G^2$ joins distinct vertices at distance one or two in $G$. Its peripheral set
$B(G^2)$ consists of vertices whose eccentricity equals its diameter. The degree is computed
in the **whole square**. The final diameter term refers to the **original graph**.

## Proof

Choose a peripheral vertex of largest degree in the square. A walk in the square expands to
a walk of at most twice its length in $G$. Together with the reverse distance estimate, this
bounds the diameter term by the chosen vertex's eccentricity in $G$ plus one.

For $n$ vertices, a connected domination and colouring argument gives $L_s+b\ge n+1$.
Counting distance layers then reduces any violation to a vertex with exactly one other
vertex outside its closed ball of radius two. A longest induced path through this pair
yields an induced cycle. Two applications of the gap lemma rule out this last case.

## Statement and source audit

[`Challenge.lean`](Challenge.lean) states `WrittenOnTheWallII.GraphConjecture182.conjecture182`
as in [formal-conjectures PR #10718](https://github.com/google-deepmind/formal-conjectures/pull/10718) at
[`0e457fdf7244d0b3bf7be51be876ac8a8db214c5`](https://github.com/google-deepmind/formal-conjectures/blob/0e457fdf7244d0b3bf7be51be876ac8a8db214c5/FormalConjectures/WrittenOnTheWallII/GraphConjecture182.lean).
[`Solution.lean`](Solution.lean) proves the same statement via
[`proof182`](WOWII182/Proof.lean). The two modules are built separately.

The source proof is [`WowiiLean/WOWII182_183.lean`](https://github.com/seryn33/wowii-lean/blob/3f1dd0633dbf216d7aeb21e6657e935a42fbf129/WowiiLean/WOWII182_183.lean#L1558) in
`seryn33/wowii-lean`, revision `3f1dd0633dbf216d7aeb21e6657e935a42fbf129` (Lean 4.34.1).
Its [`audit182` declaration](https://github.com/seryn33/wowii-lean/blob/3f1dd0633dbf216d7aeb21e6657e935a42fbf129/Audit.lean#L14) uses the
[formal-conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/e7cc25ef7907e85531f9d50f775cf9f341359c46/FormalConjectures/WrittenOnTheWallII/GraphConjecture182.lean) at `e7cc25ef7907e85531f9d50f775cf9f341359c46`.

```lean
theorem audit182.{u} : type_of% @WrittenOnTheWallII.GraphConjecture182.conjecture182.{u} := @proof182.{u}
```

The audit checks the type of the original proof directly against the formal-conjectures
declaration. The PR leaves that statement unchanged.

The port uses Mathlib alone and omits the formal-conjectures category attribute.
The [graph invariants](https://github.com/google-deepmind/formal-conjectures/tree/e7cc25ef7907e85531f9d50f775cf9f341359c46/FormalConjecturesForMathlib/Combinatorics/SimpleGraph) appear in the Challenge and
[`WOWII182/Defs.lean`](WOWII182/Defs.lean).

The declaration bodies from SpanningTree.lean and Induced.lean are copied from the supplied
formal-conjectures extracts. The complete upstream library was unavailable during the
offline port, so the extracts could not be independently compared with that revision.

In `graphSquare`, adjacency means `u ≠ v ∧ G.edist u v ≤ 2`. Membership in
`maxEccentricityVertices` means `G.eccent v = G.ediam`. Both equations are reconstructed
from the source proofs (SquareMetric.one_step, expand and per_bound). Their upstream
declaration text was unavailable for comparison.

## Provenance

[Samuel De Queiroz](https://orcid.org/0009-0003-7113-7784) ([`seryn33`](https://github.com/seryn33))
is the author and responsible maintainer.
Samuel De Queiroz supervised the AI models that assisted with the proof. The source
describes this assistance as substantial and does not identify the original models. OpenAI
Codex assisted with the Lean 4.35.0 port, documentation and local checks.
No independent human review of this port is claimed.

The [source account](https://github.com/seryn33/wowii-lean/blob/3f1dd0633dbf216d7aeb21e6657e935a42fbf129/README.md#status-and-prior-work)
reports that the [WOWII register](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) listed the problem as open,
pending review, on 16–17 December 2026.
The register records a candidate proof from Mark Claf dated 4 December 2026, still
unreviewed.
Priority has not been established. Further credits and scope are in
[formalization.yaml](formalization.yaml) and [NOTICE](NOTICE).

## Build and verification

Lean and Mathlib are pinned to **v4.35.0**. Start in the repository root with the pinned
dependencies available locally. On a fresh networked installation, `lake exe cache get`
can populate the Mathlib cache before the build.

```sh
lake build
lake env leanchecker -v WOWII182.Defs
lake env leanchecker -v WOWII182.Proof
lake env leanchecker -v WOWII182
lake env leanchecker -v Challenge
lake env leanchecker -v Solution
printf '%s\n' 'import Solution' '#print axioms WrittenOnTheWallII.GraphConjecture182.conjecture182' | lake env lean --stdin
python3 scripts/check-lean-sources.py
python3 scripts/check-alignment.py
ruby scripts/validate-formalization.rb
```

Expect one unfinished-proof warning in the Challenge. The permitted axioms are
`propext`, `Quot.sound` and `Classical.choice`. The counts in the metadata refer to the
proof development. Comparator checks listed definitions by type and safety, so this
package also checks that the definition texts agree. The alignment script compares the
namespace, variables, local scope and statement to a digest of the pinned PR header.
Pass the original PR head file as its optional argument to compare directly.

On Linux with `bwrap` and cache access, run `bash scripts/verify-comparator.sh`.
The manual [Palomar workflow](.github/workflows/palomar-preflight.yml) calls the full
mechanical preflight for the selected commit. Its authorization statement is for a
responsible author or maintainer. Only run it if that describes you. Local checks do
not establish a Palomar preflight result or registration.

Licensed under the [Apache License 2.0](LICENSE).
