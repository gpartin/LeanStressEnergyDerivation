# Top-down red-team audit

## Critical finding: only the energy row is closed

`energyMoment_hasDerivAt` and `centered_energy_moment_balance` concern energy flow. Stage 7 derives only the planar axial momentum and stress from the native centered update. Its onsite remainder measures the discrepancy between the nonlinear force contraction and the second-neighbor potential difference. Its area remainder measures the analogous discrepancy between the tangent and the finite exterior-area increment. Both are calculated from the middle layer. No conservation or cancellation assumption is used. Flux telescopes over a ring, leaving the two remainders in the total balance. A full rank-two tensor and a controlled continuum limit remain open.

## High finding: centered evolution has a work defect

The nonlinear centered recurrence is not granted exact stepwise Hamiltonian conservation by the continuous-time action. **Fix applied:** `centered_energy_moment_balance` includes `centeredMomentDefect` exactly, using Core's `centeredWorkDefect`.

## High finding: prior work overlaps the block-flux algebra

C19Core and LeanNoether already prove scalar regional flux and translation-moment identities. **Fix applied:** the README and derivation ledger identify those providers. The distinct new results are the current-Core derivative composition, centered moment identity, and the C19-directed geometric flux representation. No claim of priority for the block-flux algebra is made.

## High finding: a coordinate is a readout

An arbitrary block label has no physical length. **Fix applied:** all moment theorems quantify over the supplied coordinate; no ruler or SI scale is inferred. `energyCurrent_translate` proves invariance under changing its origin.

## High finding: a graph cone is not a physical light cone

The finite-domain proof counts synchronous updates and C19 bonds. It cannot by itself assign SI seconds or lengths, and the path-coordinate bounds are about literal C19 hop labels. **Fix applied:** `c19IteratedHalo_iff_path` supplies an exact path certificate; `c19_cone_has_bounded_path` relates its hop labels to the one-axis and Manhattan bounds. The README and card claim only native finite propagation, not a calibrated speed of light or Lorentz cone.

## High finding: regional energy reads one extra bond

A regional potential shares bonds crossing the boundary, so the region's field cone alone is insufficient to compare its energy. **Fix applied:** `regionEnergy_congr` includes the one-bond energy halo, and `measured_energy_finite_domain` starts from that halo enlarged by the requested number of updates. The theorem includes both Ψ and χ and the actual centered two-layer velocity.

## Remaining acceptance gate

Compile the strengthened owner library and `Audit.lean` without warnings, `sorry`, or unexpected axioms. Publish and pin the new source revision, update the C19Workspace registry, port the new theorems against the current LeanPool base, and rerun the complete local precheck. A passing owner build alone is not a LeanPool precheck.
