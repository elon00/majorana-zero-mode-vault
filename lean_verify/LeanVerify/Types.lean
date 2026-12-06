-- Grounded in majorana-zero-mode-vault (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def majorana_zero_mode_vaultUnitCostWei : Nat := 100000
def majorana_zero_mode_vaultMaxCap : Nat := 10000
def majorana_zero_mode_vaultDecimals : Nat := 18
inductive MajoranaZeroModeVaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
