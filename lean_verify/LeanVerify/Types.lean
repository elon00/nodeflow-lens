-- Grounded in nodeflow-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodeflow_lensUnitCostWei : Nat := 100000
def nodeflow_lensMaxCap : Nat := 10000
def nodeflow_lensDecimals : Nat := 18
inductive NodeflowLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
