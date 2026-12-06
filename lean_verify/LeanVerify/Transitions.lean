import LeanVerify.State
namespace LeanVerify
def majorana_zero_mode_vaultMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * majorana_zero_mode_vaultUnitCostWei then none
  else if st.totalSupply + amount > majorana_zero_mode_vaultMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def majorana_zero_mode_vaultAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
