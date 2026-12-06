import LeanVerify.Invariants
namespace LeanVerify
theorem panoramix_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : panoramix_gateMint st amt val = none := by
  simp [panoramix_gateMint, hLock]

theorem panoramix_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * panoramix_gateUnitCostWei) : panoramix_gateMint st amt val = none := by
  unfold panoramix_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem panoramix_gate_zero_owner_rejected (st : ContractState) :
    panoramix_gateAcceptOwner st 0 = none := by
  simp [panoramix_gateAcceptOwner]
end LeanVerify
