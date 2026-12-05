import LeanVerify.Invariants
namespace LeanVerify
theorem aigate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aigate_lensMint st amt val = none := by
  simp [aigate_lensMint, hLock]

theorem aigate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aigate_lensUnitCostWei) : aigate_lensMint st amt val = none := by
  unfold aigate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem aigate_lens_zero_owner_rejected (st : ContractState) :
    aigate_lensAcceptOwner st 0 = none := by
  simp [aigate_lensAcceptOwner]
end LeanVerify
