import LeanVerify.Invariants
namespace LeanVerify
theorem nodeflow_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nodeflow_lensMint st amt val = none := by
  simp [nodeflow_lensMint, hLock]

theorem nodeflow_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nodeflow_lensUnitCostWei) : nodeflow_lensMint st amt val = none := by
  unfold nodeflow_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem nodeflow_lens_zero_owner_rejected (st : ContractState) :
    nodeflow_lensAcceptOwner st 0 = none := by
  simp [nodeflow_lensAcceptOwner]
end LeanVerify
