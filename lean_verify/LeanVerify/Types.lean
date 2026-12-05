-- Grounded in mockx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mockx_runUnitCostWei : Nat := 100000
def mockx_runMaxCap : Nat := 10000
def mockx_runDecimals : Nat := 18
inductive MockxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
