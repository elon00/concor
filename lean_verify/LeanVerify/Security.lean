import LeanVerify.Invariants
namespace LeanVerify
theorem concor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : concorMint st amt val = none := by
  simp [concorMint, hLock]

theorem concor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * concorUnitCostWei) : concorMint st amt val = none := by
  unfold concorMint
  simp [Nat.not_le_of_lt hUnder]

theorem concor_zero_owner_rejected (st : ContractState) :
    concorAcceptOwner st 0 = none := by
  simp [concorAcceptOwner]
end LeanVerify
