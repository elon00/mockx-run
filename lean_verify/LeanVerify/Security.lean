import LeanVerify.Invariants
namespace LeanVerify
theorem mockx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mockx_runMint st amt val = none := by
  simp [mockx_runMint, hLock]

theorem mockx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mockx_runUnitCostWei) : mockx_runMint st amt val = none := by
  unfold mockx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem mockx_run_zero_owner_rejected (st : ContractState) :
    mockx_runAcceptOwner st 0 = none := by
  simp [mockx_runAcceptOwner]
end LeanVerify
