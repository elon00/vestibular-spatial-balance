import LeanVerify.State
namespace LeanVerify
def vestibular_spatial_balanceMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * vestibular_spatial_balanceUnitCostWei then none
  else if st.totalSupply + amount > vestibular_spatial_balanceMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def vestibular_spatial_balanceAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
