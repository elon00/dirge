import LeanVerify.Invariants
namespace LeanVerify
theorem dirge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dirgeMint st amt val = none := by
  simp [dirgeMint, hLock]

theorem dirge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dirgeUnitCostWei) : dirgeMint st amt val = none := by
  unfold dirgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem dirge_zero_owner_rejected (st : ContractState) :
    dirgeAcceptOwner st 0 = none := by
  simp [dirgeAcceptOwner]
end LeanVerify
