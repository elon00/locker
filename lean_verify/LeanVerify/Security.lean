import LeanVerify.Invariants
namespace LeanVerify
theorem locker_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lockerMint st amt val = none := by
  simp [lockerMint, hLock]

theorem locker_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lockerUnitCostWei) : lockerMint st amt val = none := by
  unfold lockerMint
  simp [Nat.not_le_of_lt hUnder]

theorem locker_zero_owner_rejected (st : ContractState) :
    lockerAcceptOwner st 0 = none := by
  simp [lockerAcceptOwner]
end LeanVerify
