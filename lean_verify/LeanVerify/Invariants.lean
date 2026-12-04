import LeanVerify.Transitions
namespace LeanVerify
def fiatzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fiatzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
