import LeanVerify.Invariants
namespace LeanVerify
theorem thermoreceptor_thermal_gov_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thermoreceptor_thermal_govMint st amt val = none := by
  simp [thermoreceptor_thermal_govMint, hLock]

theorem thermoreceptor_thermal_gov_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thermoreceptor_thermal_govUnitCostWei) : thermoreceptor_thermal_govMint st amt val = none := by
  unfold thermoreceptor_thermal_govMint
  simp [Nat.not_le_of_lt hUnder]

theorem thermoreceptor_thermal_gov_zero_owner_rejected (st : ContractState) :
    thermoreceptor_thermal_govAcceptOwner st 0 = none := by
  simp [thermoreceptor_thermal_govAcceptOwner]
end LeanVerify
