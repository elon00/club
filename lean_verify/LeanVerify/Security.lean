import LeanVerify.Invariants
namespace LeanVerify
theorem club_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : clubMint st amt val = none := by
  simp [clubMint, hLock]

theorem club_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * clubUnitCostWei) : clubMint st amt val = none := by
  unfold clubMint
  simp [Nat.not_le_of_lt hUnder]

theorem club_zero_owner_rejected (st : ContractState) :
    clubAcceptOwner st 0 = none := by
  simp [clubAcceptOwner]
end LeanVerify
