-- Grounded in entropy-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def entropy_runUnitCostWei : Nat := 100000
def entropy_runMaxCap : Nat := 10000
def entropy_runDecimals : Nat := 18
inductive EntropyRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
