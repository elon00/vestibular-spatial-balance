import LeanVerify.Correctness
namespace LeanVerify
def vestibular_spatial_balanceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vestibular_spatial_balanceMint vestibular_spatial_balanceInit 2 (2 * vestibular_spatial_balanceUnitCostWei)).isSome = true := by decide
example : vestibular_spatial_balanceMint { vestibular_spatial_balanceInit with locked := 2 } 1 vestibular_spatial_balanceUnitCostWei = none := by decide
example : vestibular_spatial_balanceAcceptOwner vestibular_spatial_balanceInit 0 = none := by decide
end LeanVerify
