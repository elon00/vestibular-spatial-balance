import LeanVerify.Transitions
namespace LeanVerify
def vestibular_spatial_balanceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vestibular_spatial_balanceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
