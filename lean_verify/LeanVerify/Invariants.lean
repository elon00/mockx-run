import LeanVerify.Transitions
namespace LeanVerify
def mockx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mockx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
