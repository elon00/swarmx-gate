import LeanVerify.Invariants
namespace LeanVerify
theorem swarmx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swarmx_gateMint st amt val = none := by
  simp [swarmx_gateMint, hLock]

theorem swarmx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swarmx_gateUnitCostWei) : swarmx_gateMint st amt val = none := by
  unfold swarmx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem swarmx_gate_zero_owner_rejected (st : ContractState) :
    swarmx_gateAcceptOwner st 0 = none := by
  simp [swarmx_gateAcceptOwner]
end LeanVerify
