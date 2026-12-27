# C19 energy transport toward stress–energy

This Lean 4 project starts from the unchanged C19Core action at commit
`57b1b5123c87c1682579c48e507bd1827476f6d5` (Lean 4.36.0). It proves the
energy-transport part of a stress–energy derivation:

- The exact regional power from the native action is antisymmetric across block interfaces.
- The first spatial moment of regional energy has a derivative equal to the oriented interface current.
- The native centered update obeys the corresponding identity **with its centered work defect retained**.
- C19 face and edge offsets give a unique parallel vector representation of each directed bond power, with geometric factors 1 and 1/2.
- The full reciprocal Ψ–χ update has an exact finite domain of dependence on the native bond graph. A perturbation outside the required C19 halo cannot alter either field or a regional energy measurement during the stated number of updates.
- The C19 halo has an explicit face/edge path certificate. A path of `n` native hops changes any cube coordinate by at most `n` and its total coordinate displacement by at most `2n`.

This is the energy row (`T⁰⁰`, `T⁰ᵃ`) of a prospective stress–energy tensor.
The spatial momentum density and stress (`Tᵃ⁰`, `Tᵃᵇ`) and a controlled
continuum tensor limit are **not yet derived**. No Einstein equation, exact
nonlinear stepwise Hamiltonian conservation, or Lorentz symmetry follows from
these theorems.

The causal result is for the finite synchronous native update and its graph
neighborhood. It does not fix a physical light speed or supply an SI ruler.

The action has native complex Ψ and χ fields, C19 face weight 2, edge weight 1,
χ₀ = 19 and normalized kinetic weight B = 1 at this Core pin. No field,
coupling, update rule, or boundary condition is added here. The block coordinate
is an observer readout, supplied explicitly as an argument.

## Build

```sh
lake build
```

The complete imported-environment check is in
`LeanStressEnergyDerivation/Audit.lean`. Local development can use a private
Lake package override; `.lake/` is excluded from the source release.

See [DERIVATION.md](DERIVATION.md) for the staged proof chain and
[RED_TEAM.md](RED_TEAM.md) for the scope audit.

## Research preprint

[Native Energy Transport and Finite Causal Domains from a Two-Field C19 Lattice Action](https://doi.org/10.5281/zenodo.25672429) (version 1.0, December 26, 2026). [Archived manuscript and source](paper/README.md) · [Concept DOI](https://doi.org/10.5281/zenodo.25672428) · [LeanPool submission #1599](https://github.com/LeanPool/lean-pool/pull/1599).

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
