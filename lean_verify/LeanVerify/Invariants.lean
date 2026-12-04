import LeanVerify.Transitions
namespace LeanVerify
def leadSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leadMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
