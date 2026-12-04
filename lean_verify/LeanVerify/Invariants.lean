import LeanVerify.Transitions
namespace LeanVerify
def dirgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dirgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
