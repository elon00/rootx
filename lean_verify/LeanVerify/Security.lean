import LeanVerify.Invariants
namespace LeanVerify
theorem rootx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rootxMint st amt val = none := by
  simp [rootxMint, hLock]

theorem rootx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rootxUnitCostWei) : rootxMint st amt val = none := by
  unfold rootxMint
  simp [Nat.not_le_of_lt hUnder]

theorem rootx_zero_owner_rejected (st : ContractState) :
    rootxAcceptOwner st 0 = none := by
  simp [rootxAcceptOwner]
end LeanVerify
