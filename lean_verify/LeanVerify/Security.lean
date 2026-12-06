import LeanVerify.Invariants
namespace LeanVerify
theorem vestibular_spatial_balance_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vestibular_spatial_balanceMint st amt val = none := by
  simp [vestibular_spatial_balanceMint, hLock]

theorem vestibular_spatial_balance_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vestibular_spatial_balanceUnitCostWei) : vestibular_spatial_balanceMint st amt val = none := by
  unfold vestibular_spatial_balanceMint
  simp [Nat.not_le_of_lt hUnder]

theorem vestibular_spatial_balance_zero_owner_rejected (st : ContractState) :
    vestibular_spatial_balanceAcceptOwner st 0 = none := by
  simp [vestibular_spatial_balanceAcceptOwner]
end LeanVerify
