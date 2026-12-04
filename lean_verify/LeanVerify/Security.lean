import LeanVerify.Invariants
namespace LeanVerify
theorem candela_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : candelaMint st amt val = none := by
  simp [candelaMint, hLock]

theorem candela_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * candelaUnitCostWei) : candelaMint st amt val = none := by
  unfold candelaMint
  simp [Nat.not_le_of_lt hUnder]

theorem candela_zero_owner_rejected (st : ContractState) :
    candelaAcceptOwner st 0 = none := by
  simp [candelaAcceptOwner]
end LeanVerify
