-- Grounded in billet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def billetUnitCostWei : Nat := 1
def billetMaxCap : Nat := 10000
def billetDecimals : Nat := 9
inductive BilletErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
