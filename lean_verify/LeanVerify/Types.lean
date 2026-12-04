-- Grounded in halozk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def halozkUnitCostWei : Nat := 1
def halozkMaxCap : Nat := 10000
def halozkDecimals : Nat := 9
inductive HalozkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
