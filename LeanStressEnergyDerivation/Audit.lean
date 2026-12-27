/-
Copyright (c) 2026 G. D. Partin. All rights reserved.
Released under MIT license as described in the file LICENSE.
Authors: G. D. Partin
-/
module

public import LeanStressEnergyDerivation.SpatialFlux
public import LeanStressEnergyDerivation.C19Path
public import LeanStressEnergyDerivation.MomentumWindow

#check StressEnergy.energyMoment_hasDerivAt
#check StressEnergy.centered_energy_moment_balance
#check StressEnergy.directedEnergyFlux_projection
#check StressEnergy.parallel_flux_unique
#check StressEnergy.spatial_energy_moment_hasDerivAt

#print axioms StressEnergy.energyMoment_hasDerivAt
#print axioms StressEnergy.centered_energy_moment_balance
#print axioms StressEnergy.directedEnergyFlux_projection
#print axioms StressEnergy.parallel_flux_unique
#print axioms StressEnergy.advance_agreesOn
#print axioms StressEnergy.pair_finite_domain
#print axioms StressEnergy.measured_energy_finite_domain
#print axioms StressEnergy.c19_pair_finite_domain
#print axioms StressEnergy.c19_energy_finite_domain
#print axioms StressEnergy.c19IteratedHalo_iff_path
#print axioms StressEnergy.path_l1_bound
#print axioms StressEnergy.c19_cone_has_bounded_path

#check StressEnergy.Momentum.native_planar_momentum_balance
#check StressEnergy.Momentum.native_segment_momentum_balance
#check StressEnergy.Momentum.native_ring_momentum_balance
#check StressEnergy.Momentum.centered_readout_relation
#print axioms StressEnergy.Momentum.native_segment_momentum_balance
#print axioms StressEnergy.Momentum.native_ring_momentum_balance
#print axioms StressEnergy.Momentum.centered_readout_relation
