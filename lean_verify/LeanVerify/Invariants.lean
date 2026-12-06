import LeanVerify.Transitions
namespace LeanVerify
def zkreg_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkreg_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
