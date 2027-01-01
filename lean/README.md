# Resistance caps in Lean 4

Use the pinned toolchain and Mathlib. Run the following from this directory.

```
lake exe cache get
lake build
lake env lean AxiomAudit.lean
for m in Model Upper Lower Main; do
  lake env leanchecker -v ThetaFaultMinimax.$m || exit 1
done
```

Model defines positive edge arrays, series resistance, pole resistance, vertex coordinates and the three kinds of pair needed after a cut. Lower proves the budget constraint and strict separation. Upper proves the cycle estimate for cuts and balanced feasibility. Main proves the least value for normalized arrays. The aggregate import file introduces no declarations.

A physical design c is represented by D times c. All resistances then scale by 1/D. The positive variable s satisfies s^2 = L(L-1). The scalar D is s+m. The graph interpretation and the classification of all optimal splits belong to the manuscript.

Challenge.lean is a statement template excluded from the proof library. Its twelve required placeholders are compared against the compiled theorems by lean-challenge-check. AxiomAudit.lean prints their dependencies.

The Lean 4.36 command line treats a name as a module prefix. The combined prefix run exited 139 on the build host. Use the individual invocations above for the proofs. The same checker can replay just the import-only root from the compiled dependencies.

```
lake env lean --stdin <<'EOF_LEAN'
import LeanChecker
#eval replayFromImports `ThetaFaultMinimax
EOF_LEAN
```
