import LeanVerify.Invariants
namespace LeanVerify
theorem hymnal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hymnalMint st amt val = none := by
  simp [hymnalMint, hLock]

theorem hymnal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hymnalUnitCostWei) : hymnalMint st amt val = none := by
  unfold hymnalMint
  simp [Nat.not_le_of_lt hUnder]

theorem hymnal_zero_owner_rejected (st : ContractState) :
    hymnalAcceptOwner st 0 = none := by
  simp [hymnalAcceptOwner]
end LeanVerify
