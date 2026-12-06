import LeanVerify.Security
namespace LeanVerify
theorem condor_thermal_uplink_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : condor_thermal_uplinkMint st amt val = some st') :
    st'.totalSupply <= condor_thermal_uplinkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold condor_thermal_uplinkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem condor_thermal_uplink_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : condor_thermal_uplinkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold condor_thermal_uplinkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
