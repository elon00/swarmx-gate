-- Grounded in swarmx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swarmx_gateUnitCostWei : Nat := 100000
def swarmx_gateMaxCap : Nat := 10000
def swarmx_gateDecimals : Nat := 18
inductive SwarmxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
