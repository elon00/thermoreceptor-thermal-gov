import LeanVerify.Transitions
namespace LeanVerify
def thermoreceptor_thermal_govSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thermoreceptor_thermal_govMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
