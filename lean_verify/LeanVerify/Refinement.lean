import LeanVerify.Correctness
namespace LeanVerify
def condor_thermal_uplinkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (condor_thermal_uplinkMint condor_thermal_uplinkInit 2 (2 * condor_thermal_uplinkUnitCostWei)).isSome = true := by decide
example : condor_thermal_uplinkMint { condor_thermal_uplinkInit with locked := 2 } 1 condor_thermal_uplinkUnitCostWei = none := by decide
example : condor_thermal_uplinkAcceptOwner condor_thermal_uplinkInit 0 = none := by decide
end LeanVerify
