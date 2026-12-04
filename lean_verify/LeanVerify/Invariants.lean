import LeanVerify.Transitions
namespace LeanVerify
def attestxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= attestxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
