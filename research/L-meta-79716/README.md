# L-meta-79716: checked 14-gate upper bound

**Partial result: at most 14 gates; optimality unproved.**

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
publishes the checked upper bound; that exact-minimum task remains unresolved.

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
lake build PEqualNP.Defs
lake env lean ../research/L-meta-79716/UpperBound.lean
```

The final command should exit successfully without errors. It checks the theorem
with Lean's kernel; no SAT solver or external certificate is needed to reproduce
this upper bound. Keep the pinned dependency files unchanged.

Checked on 2026-12-03.
