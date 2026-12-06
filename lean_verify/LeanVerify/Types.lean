-- Grounded in prunex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prunex_lensUnitCostWei : Nat := 100000
def prunex_lensMaxCap : Nat := 10000
def prunex_lensDecimals : Nat := 18
inductive PrunexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
