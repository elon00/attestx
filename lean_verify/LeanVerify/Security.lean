import LeanVerify.Invariants
namespace LeanVerify
theorem attestx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : attestxMint st amt val = none := by
  simp [attestxMint, hLock]

theorem attestx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * attestxUnitCostWei) : attestxMint st amt val = none := by
  unfold attestxMint
  simp [Nat.not_le_of_lt hUnder]

theorem attestx_zero_owner_rejected (st : ContractState) :
    attestxAcceptOwner st 0 = none := by
  simp [attestxAcceptOwner]
end LeanVerify
