-- Grounded in zkreg-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkreg_kitUnitCostWei : Nat := 100000
def zkreg_kitMaxCap : Nat := 10000
def zkreg_kitDecimals : Nat := 18
inductive ZkregKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
