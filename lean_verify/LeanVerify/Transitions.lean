import LeanVerify.State
namespace LeanVerify
def thermoreceptor_thermal_govMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * thermoreceptor_thermal_govUnitCostWei then none
  else if st.totalSupply + amount > thermoreceptor_thermal_govMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def thermoreceptor_thermal_govAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
