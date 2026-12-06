-- Grounded in themis-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def themis_runUnitCostWei : Nat := 100000
def themis_runMaxCap : Nat := 10000
def themis_runDecimals : Nat := 18
inductive ThemisRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
