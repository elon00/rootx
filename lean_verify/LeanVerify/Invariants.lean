import LeanVerify.Transitions
namespace LeanVerify
def rootxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rootxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
