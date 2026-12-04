import LeanVerify.Invariants
namespace LeanVerify
theorem fiatz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fiatzMint st amt val = none := by
  simp [fiatzMint, hLock]

theorem fiatz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fiatzUnitCostWei) : fiatzMint st amt val = none := by
  unfold fiatzMint
  simp [Nat.not_le_of_lt hUnder]

theorem fiatz_zero_owner_rejected (st : ContractState) :
    fiatzAcceptOwner st 0 = none := by
  simp [fiatzAcceptOwner]
end LeanVerify
