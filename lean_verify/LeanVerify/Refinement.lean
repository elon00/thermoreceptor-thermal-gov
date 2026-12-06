import LeanVerify.Correctness
namespace LeanVerify
def thermoreceptor_thermal_govInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thermoreceptor_thermal_govMint thermoreceptor_thermal_govInit 2 (2 * thermoreceptor_thermal_govUnitCostWei)).isSome = true := by decide
example : thermoreceptor_thermal_govMint { thermoreceptor_thermal_govInit with locked := 2 } 1 thermoreceptor_thermal_govUnitCostWei = none := by decide
example : thermoreceptor_thermal_govAcceptOwner thermoreceptor_thermal_govInit 0 = none := by decide
end LeanVerify
