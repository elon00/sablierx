-- Grounded in sablierx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sablierxUnitCostWei : Nat := 100000
def sablierxMaxCap : Nat := 10000
def sablierxDecimals : Nat := 18
inductive SablierxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
