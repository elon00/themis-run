import LeanVerify.Invariants
namespace LeanVerify
theorem themis_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : themis_runMint st amt val = none := by
  simp [themis_runMint, hLock]

theorem themis_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * themis_runUnitCostWei) : themis_runMint st amt val = none := by
  unfold themis_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem themis_run_zero_owner_rejected (st : ContractState) :
    themis_runAcceptOwner st 0 = none := by
  simp [themis_runAcceptOwner]
end LeanVerify
