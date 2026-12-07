import LeanVerify.Invariants
namespace LeanVerify
theorem majorana_zero_mode_vault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : majorana_zero_mode_vaultMint st amt val = none := by
  simp [majorana_zero_mode_vaultMint, hLock]

theorem majorana_zero_mode_vault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * majorana_zero_mode_vaultUnitCostWei) : majorana_zero_mode_vaultMint st amt val = none := by
  unfold majorana_zero_mode_vaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem majorana_zero_mode_vault_zero_owner_rejected (st : ContractState) :
    majorana_zero_mode_vaultAcceptOwner st 0 = none := by
  simp [majorana_zero_mode_vaultAcceptOwner]
end LeanVerify
