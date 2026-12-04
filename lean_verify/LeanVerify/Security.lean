import LeanVerify.Invariants
namespace LeanVerify
theorem peepx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : peepxMint st amt val = none := by
  simp [peepxMint, hLock]

theorem peepx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * peepxUnitCostWei) : peepxMint st amt val = none := by
  unfold peepxMint
  simp [Nat.not_le_of_lt hUnder]

theorem peepx_zero_owner_rejected (st : ContractState) :
    peepxAcceptOwner st 0 = none := by
  simp [peepxAcceptOwner]
end LeanVerify
