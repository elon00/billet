import LeanVerify.Invariants
namespace LeanVerify
theorem billet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : billetMint st amt val = none := by
  simp [billetMint, hLock]

theorem billet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * billetUnitCostWei) : billetMint st amt val = none := by
  unfold billetMint
  simp [Nat.not_le_of_lt hUnder]

theorem billet_zero_owner_rejected (st : ContractState) :
    billetAcceptOwner st 0 = none := by
  simp [billetAcceptOwner]
end LeanVerify
