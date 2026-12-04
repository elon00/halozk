import LeanVerify.Transitions
namespace LeanVerify
def halozkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= halozkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
