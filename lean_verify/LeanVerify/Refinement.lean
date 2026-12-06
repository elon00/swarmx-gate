import LeanVerify.Correctness
namespace LeanVerify
def swarmx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swarmx_gateMint swarmx_gateInit 2 (2 * swarmx_gateUnitCostWei)).isSome = true := by decide
example : swarmx_gateMint { swarmx_gateInit with locked := 2 } 1 swarmx_gateUnitCostWei = none := by decide
example : swarmx_gateAcceptOwner swarmx_gateInit 0 = none := by decide
end LeanVerify
