import LeanVerify.Invariants
namespace LeanVerify
theorem condor_thermal_uplink_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : condor_thermal_uplinkMint st amt val = none := by
  simp [condor_thermal_uplinkMint, hLock]

theorem condor_thermal_uplink_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * condor_thermal_uplinkUnitCostWei) : condor_thermal_uplinkMint st amt val = none := by
  unfold condor_thermal_uplinkMint
  simp [Nat.not_le_of_lt hUnder]

theorem condor_thermal_uplink_zero_owner_rejected (st : ContractState) :
    condor_thermal_uplinkAcceptOwner st 0 = none := by
  simp [condor_thermal_uplinkAcceptOwner]
end LeanVerify
