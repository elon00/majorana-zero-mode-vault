import LeanVerify.Security
namespace LeanVerify
theorem majorana_zero_mode_vault_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : majorana_zero_mode_vaultMint st amt val = some st') :
    st'.totalSupply <= majorana_zero_mode_vaultMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold majorana_zero_mode_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem majorana_zero_mode_vault_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : majorana_zero_mode_vaultMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold majorana_zero_mode_vaultMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
