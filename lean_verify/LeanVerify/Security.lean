import LeanVerify.Invariants
namespace LeanVerify
theorem prunex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prunex_lensMint st amt val = none := by
  simp [prunex_lensMint, hLock]

theorem prunex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prunex_lensUnitCostWei) : prunex_lensMint st amt val = none := by
  unfold prunex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem prunex_lens_zero_owner_rejected (st : ContractState) :
    prunex_lensAcceptOwner st 0 = none := by
  simp [prunex_lensAcceptOwner]
end LeanVerify
