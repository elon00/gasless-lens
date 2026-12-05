-- Grounded in gasless-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasless_lensUnitCostWei : Nat := 100000
def gasless_lensMaxCap : Nat := 10000
def gasless_lensDecimals : Nat := 18
inductive GaslessLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
