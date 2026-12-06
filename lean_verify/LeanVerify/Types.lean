-- Grounded in zkreg-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkreg_lensUnitCostWei : Nat := 100000
def zkreg_lensMaxCap : Nat := 10000
def zkreg_lensDecimals : Nat := 18
inductive ZkregLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
