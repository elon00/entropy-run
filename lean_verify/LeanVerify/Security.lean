import LeanVerify.Invariants
namespace LeanVerify
theorem entropy_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : entropy_runMint st amt val = none := by
  simp [entropy_runMint, hLock]

theorem entropy_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * entropy_runUnitCostWei) : entropy_runMint st amt val = none := by
  unfold entropy_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem entropy_run_zero_owner_rejected (st : ContractState) :
    entropy_runAcceptOwner st 0 = none := by
  simp [entropy_runAcceptOwner]
end LeanVerify
