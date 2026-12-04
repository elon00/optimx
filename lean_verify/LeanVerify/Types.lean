-- Grounded in optimx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optimxUnitCostWei : Nat := 1
def optimxMaxCap : Nat := 10000
def optimxDecimals : Nat := 9
inductive OptimxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
