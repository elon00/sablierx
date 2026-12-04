import LeanVerify.Transitions
namespace LeanVerify
def sablierxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sablierxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
