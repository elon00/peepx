-- Grounded in peepx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def peepxUnitCostWei : Nat := 1
def peepxMaxCap : Nat := 10000
def peepxDecimals : Nat := 9
inductive PeepxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
