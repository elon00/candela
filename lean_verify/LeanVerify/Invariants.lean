import LeanVerify.Transitions
namespace LeanVerify
def candelaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= candelaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
