# Top-down red-team audit

## Critical finding: only the energy row is closed

`energyMoment_hasDerivAt` and `centered_energy_moment_balance` concern energy flow. A full rank-two stress–energy tensor needs spatial momentum density, momentum flux, and a controlled limit. The exact finite C19 lattice has only discrete spatial translations; a continuum Noether momentum law cannot be silently asserted. **Fix:** keep the LeanPool project claim to native energy transport until Stage 4 is proved. Do not introduce a structure with an assumed divergence-zero field.

## High finding: centered evolution has a work defect

The nonlinear centered recurrence is not granted exact stepwise Hamiltonian conservation by the continuous-time action. **Fix applied:** `centered_energy_moment_balance` includes `centeredMomentDefect` exactly, using Core's `centeredWorkDefect`.

## High finding: prior work overlaps the block-flux algebra

C19Core and LeanNoether already prove scalar regional flux and translation-moment identities. **Fix applied:** the README and derivation ledger identify those providers. The distinct new results are the current-Core derivative composition, centered moment identity, and the C19-directed geometric flux representation. No claim of priority for the block-flux algebra is made.

## High finding: a coordinate is a readout

An arbitrary block label has no physical length. **Fix applied:** all moment theorems quantify over the supplied coordinate; no ruler or SI scale is inferred. `energyCurrent_translate` proves invariance under changing its origin.

## Remaining acceptance gate

Compile the entire owner library and `Audit.lean` without `sorry` or unexpected axioms. Pin a public owner revision, register it in C19Workspace, then make a downstream LeanPool copy from the current official base and run `leanpool_precheck.py` against the exact port. A passing Lean build alone is not a LeanPool precheck.
