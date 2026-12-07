import LeanVerify.Transitions
namespace LeanVerify
def majorana_zero_mode_vaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= majorana_zero_mode_vaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
