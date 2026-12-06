import LeanVerify.Transitions
namespace LeanVerify
def wasmx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wasmx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
