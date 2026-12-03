# L-meta-79716: Lean-checked bounds of 9–14 gates

**Partial result: at least 9 and at most 14 gates; exact minimum unproved.**

[LowerBound.lean](LowerBound.lean) proves that every circuit for this function
needs at least nine gates. [UpperBound.lean](UpperBound.lean) proves that fourteen
gates suffice. Both proofs pass Lean's kernel and depend only on the standard
axioms `propext`, `Classical.choice`, and `Quot.sound`.

[UpperBound.lean](UpperBound.lean) gives an explicit circuit for the six-input
Boolean function with truth table `18368189228885518336` (`0xFEE8EAC8EAE0A800`).
It proves `OpenGoatResearch79716.upper_bound` using the repository's
`PEqualNP.MetaComplexity.HasCircuitSize` definition:

```lean
HasCircuitSize 6
  (fun x : Fin 6 → Bool =>
    (18368189228885518336 : ℕ).testBit (tableIndex x)) 14
```

The input index is `x₀ + 2x₁ + 4x₂ + 8x₃ + 16x₄ + 32x₅`, with Boolean
inputs interpreted as zero or one. The proof checks the output on all 64 inputs.
Input wires are free. The construction uses seven AND gates and seven OR gates,
each with two inputs, and no NOT gates.

OpenGoat unit `L-meta-79716` asks for the **exact minimum**. This research branch
publishes bounds, and has not been submitted as a completed unit. The
exact-minimum task remains unresolved.

## Lower-bound proof

The proof includes AND, OR, and NOT gates under the repository's `FanInTwo`
definition. It establishes:

```lean
∀ t : ℕ, HasCircuitSize 6
  (fun x : Fin 6 → Bool =>
    (18368189228885518336 : ℕ).testBit (tableIndex x)) t → 9 ≤ t
```

Two four-input truth tables, `60072` and `65256`, each require at least six
gates. Their UNSAT certificates were produced by CaDiCaL 2.1.2 from formulas
exported by Lean, independently checked, and converted into five segments each
with the repository's LRAT proof generator. The complete packed certificates
are included in `LowerBound.lean`; Lean checks every segment with
`decide +kernel` against `LinkN.enc2` itself.

The library's one-gate elimination theorem lifts these results to seven-gate
lower bounds for both restrictions of the target at its last input. Its
two-gate elimination theorem then gives the nine-gate lower bound. The finite
truth-table identities and dependence conditions are also checked in Lean.

The original six-input certificate had about 69 million verification hints.
The two smaller certificates used here contain 82,125 hints in total, making
the full formal proof practical to reproduce.

## Construction

The circuit shares the intermediate value `t`:

```text
e = (x0 AND x3) OR (x1 AND x5) OR (x2 AND x4)
t = x3 AND x5
h = ((x2 OR x4) AND (x0 OR t))
    OR ((x0 OR x2) AND (x1 OR t))
output = e AND h
```

Computing `e` takes five gates. Computing `t` and `h` takes eight more, and the
final AND takes one: 14 gates in total. The Lean file lists the gates and their
wire indices explicitly.

## Reproduce the Lean check

Prerequisites: Git and [elan](https://github.com/leanprover/elan) on `PATH`.
The repository pins Lean **4.36.0** and Mathlib commit
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. This branch is based on repository
commit `34b687b538972ddc5ab2afced145605eb4d39516`.

From a fresh directory:

```sh
git clone --filter=blob:none --sparse \
  --branch research/l-meta-79716-14-gate-upper-bound \
  https://github.com/andreasskeidsvoll/pequalnp-proofs.git
cd pequalnp-proofs
git sparse-checkout set --no-cone '/*' '!/lean/PEqualNP/Outside/*'
cd lean
lake exe cache get
lake build PEqualNP.Defs PEqualNP.Library.LRAT.LinkN2 \
  PEqualNP.MetaComplexity.Helpers.PermInputs
lake env lean ../research/L-meta-79716/UpperBound.lean
lake env lean ../research/L-meta-79716/LowerBound.lean
```

Both final commands should exit successfully without errors. The lower-bound
file also prints its axiom dependencies. No SAT solver or external certificate
file is needed to reproduce either proof. Keep the pinned dependency files
unchanged.

Checked on 2026-12-03.
