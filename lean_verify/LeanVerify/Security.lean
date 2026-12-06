import LeanVerify.Invariants
namespace LeanVerify
theorem zkreg_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkreg_lensMint st amt val = none := by
  simp [zkreg_lensMint, hLock]

theorem zkreg_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkreg_lensUnitCostWei) : zkreg_lensMint st amt val = none := by
  unfold zkreg_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkreg_lens_zero_owner_rejected (st : ContractState) :
    zkreg_lensAcceptOwner st 0 = none := by
  simp [zkreg_lensAcceptOwner]
end LeanVerify
