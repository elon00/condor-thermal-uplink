-- Grounded in condor-thermal-uplink (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def condor_thermal_uplinkUnitCostWei : Nat := 100000
def condor_thermal_uplinkMaxCap : Nat := 10000
def condor_thermal_uplinkDecimals : Nat := 18
inductive CondorThermalUplinkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
