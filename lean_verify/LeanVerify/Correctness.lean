import LeanVerify.Security
namespace LeanVerify
theorem vestibular_spatial_balance_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : vestibular_spatial_balanceMint st amt val = some st') :
    st'.totalSupply <= vestibular_spatial_balanceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold vestibular_spatial_balanceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem vestibular_spatial_balance_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : vestibular_spatial_balanceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold vestibular_spatial_balanceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
