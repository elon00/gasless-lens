import LeanVerify.Invariants
namespace LeanVerify
theorem gasless_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasless_lensMint st amt val = none := by
  simp [gasless_lensMint, hLock]

theorem gasless_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasless_lensUnitCostWei) : gasless_lensMint st amt val = none := by
  unfold gasless_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasless_lens_zero_owner_rejected (st : ContractState) :
    gasless_lensAcceptOwner st 0 = none := by
  simp [gasless_lensAcceptOwner]
end LeanVerify
