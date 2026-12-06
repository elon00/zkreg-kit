import LeanVerify.Transitions
namespace LeanVerify
def zkreg_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkreg_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
