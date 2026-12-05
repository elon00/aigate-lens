-- Grounded in aigate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aigate_lensUnitCostWei : Nat := 100000
def aigate_lensMaxCap : Nat := 10000
def aigate_lensDecimals : Nat := 18
inductive AigateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
