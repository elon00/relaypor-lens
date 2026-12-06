import LeanVerify.Transitions
namespace LeanVerify
def relaypor_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= relaypor_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
