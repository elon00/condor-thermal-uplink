import LeanVerify.Transitions
namespace LeanVerify
def condor_thermal_uplinkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= condor_thermal_uplinkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
