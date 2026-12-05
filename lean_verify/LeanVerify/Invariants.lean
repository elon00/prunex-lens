import LeanVerify.Transitions
namespace LeanVerify
def prunex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= prunex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
