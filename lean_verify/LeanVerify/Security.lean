import LeanVerify.Invariants
namespace LeanVerify
theorem custodix_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodix_gateMint st amt val = none := by
  simp [custodix_gateMint, hLock]

theorem custodix_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodix_gateUnitCostWei) : custodix_gateMint st amt val = none := by
  unfold custodix_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem custodix_gate_zero_owner_rejected (st : ContractState) :
    custodix_gateAcceptOwner st 0 = none := by
  simp [custodix_gateAcceptOwner]
end LeanVerify
