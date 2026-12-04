-- Grounded in attestx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def attestxUnitCostWei : Nat := 100000
def attestxMaxCap : Nat := 10000
def attestxDecimals : Nat := 18
inductive AttestxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
