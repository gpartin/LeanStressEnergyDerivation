# Derivation chain

## Pin and prior proofs

- Native action and update: `C19Core` at `57b1b5123c87c1682579c48e507bd1827476f6d5`.
- Existing provider: `C19Core.Extensions.CoarseGraining.EnergyBalance` proves regional energy, antisymmetric interface power, continuous-time local energy balance, and a centered-update work defect. This project imports those declarations.
- Existing related result: `LeanNoetherDerivation.TranslationBalance` at the C19Workspace recorded revision `fc98dad...` gives a block-coordinate translation-flux algebra. Its version pins an older Core revision, so this project works directly against the current Core and makes the derivative and C19 vector geometry explicit. It does not claim the algebra itself is new.
- `C19Core.Extensions.Stencil.c19_second_moment_isotropic` already proves the weighted C19 second moment. This project does not reprove it.

## Stages

1. **Native energy transfer — closed.** Import the actual C19 action-gradient interface power. Prove skew symmetry, zero total internal divergence, and the weighted interface-moment identity. `EnergyMoment.lean`.
2. **Energy-moment evolution — closed.** Derive the continuous-time energy-moment rate and the exact centered-update identity with the native work defect. `EnergyMoment.lean`, `CenteredBalance.lean`.
3. **C19 spatial direction — closed.** Derive face/edge squared lengths and the unique parallel vector flux whose bond projection is the native scalar power. `SpatialFlux.lean`.
4. **Native action locality — closed.** Show that every onsite and bond gradient, and then the complete reciprocal update, is determined by the one-bond halo of a region. `Locality.lean`.
5. **Finite energy causality — closed.** Iterate that locality for the two committed layers; prove regional energy, including the bond share and centered velocity, is insensitive to a perturbation outside its `(n+1)`-bond cone after `n` updates. `CausalCone.lean`, `EnergyCausality.lean`.
6. **Canonical C19 path geometry — closed.** Identify the abstract bond halo with the exact eighteen-neighbor face/edge halo, extract a path certificate for every cone membership, and bound coordinate displacement of its hop labels. `C19Cone.lean`, `C19Speed.lean`, `C19Path.lean`.
7. **Native axial momentum balance.** Build the staggered momentum readout from the action's real kinetic pairing. On the planar quotient of the exact 3D update, derive the longitudinal stress across each interface and the two native translation remainders. Sum over consecutive planes, a full periodic ring, and a finite time window. `MomentumReadout.lean`, `PlanarMomentum.lean`, `MomentumWindow.lean`.

The first six stages establish energy transport and finite causal domains. Stage 7 establishes an axial impulse–momentum identity with explicit remainders. Its companion slab application compares the transverse χ, longitudinal χ and Ψ channels with common normalization and matched control evolutions. Extending the result to a continuum tensor requires action-level refinement, a physical ruler, and control of the translation remainders and transverse stresses.
