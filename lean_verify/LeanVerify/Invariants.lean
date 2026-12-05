import LeanVerify.Transitions
namespace LeanVerify
def gasless_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasless_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
