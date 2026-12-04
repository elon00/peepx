import LeanVerify.Transitions
namespace LeanVerify
def peepxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= peepxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
