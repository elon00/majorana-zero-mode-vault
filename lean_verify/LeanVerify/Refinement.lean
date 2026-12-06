import LeanVerify.Correctness
namespace LeanVerify
def majorana_zero_mode_vaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (majorana_zero_mode_vaultMint majorana_zero_mode_vaultInit 2 (2 * majorana_zero_mode_vaultUnitCostWei)).isSome = true := by decide
example : majorana_zero_mode_vaultMint { majorana_zero_mode_vaultInit with locked := 2 } 1 majorana_zero_mode_vaultUnitCostWei = none := by decide
example : majorana_zero_mode_vaultAcceptOwner majorana_zero_mode_vaultInit 0 = none := by decide
end LeanVerify
