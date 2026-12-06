import LeanVerify.Invariants
namespace LeanVerify
theorem replix_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replix_lensMint st amt val = none := by
  simp [replix_lensMint, hLock]

theorem replix_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replix_lensUnitCostWei) : replix_lensMint st amt val = none := by
  unfold replix_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem replix_lens_zero_owner_rejected (st : ContractState) :
    replix_lensAcceptOwner st 0 = none := by
  simp [replix_lensAcceptOwner]
end LeanVerify
