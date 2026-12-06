import LeanVerify.Invariants
namespace LeanVerify
theorem relaypor_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : relaypor_lensMint st amt val = none := by
  simp [relaypor_lensMint, hLock]

theorem relaypor_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * relaypor_lensUnitCostWei) : relaypor_lensMint st amt val = none := by
  unfold relaypor_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem relaypor_lens_zero_owner_rejected (st : ContractState) :
    relaypor_lensAcceptOwner st 0 = none := by
  simp [relaypor_lensAcceptOwner]
end LeanVerify
