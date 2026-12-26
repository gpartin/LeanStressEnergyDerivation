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
4. **Physical spatial stress and continuum conservation — open.** Derive the native momentum-density readout and its balance including any discrete translation defect. Prove an action-level refinement bridge and control that defect. Only then assert a full tensor with `∂_μ T^{μν}=0` in a specified continuum regime.

The first three stages are a precise finite energy-transport result. Stage 4 is necessary for the full stress–energy claim and for a LeanPool card bearing that claim.
