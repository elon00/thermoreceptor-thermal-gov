-- Grounded in thermoreceptor-thermal-gov (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thermoreceptor_thermal_govUnitCostWei : Nat := 100000
def thermoreceptor_thermal_govMaxCap : Nat := 10000
def thermoreceptor_thermal_govDecimals : Nat := 18
inductive ThermoreceptorThermalGovErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
