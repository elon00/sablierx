import LeanVerify.Invariants
namespace LeanVerify
theorem sablierx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sablierxMint st amt val = none := by
  simp [sablierxMint, hLock]

theorem sablierx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sablierxUnitCostWei) : sablierxMint st amt val = none := by
  unfold sablierxMint
  simp [Nat.not_le_of_lt hUnder]

theorem sablierx_zero_owner_rejected (st : ContractState) :
    sablierxAcceptOwner st 0 = none := by
  simp [sablierxAcceptOwner]
end LeanVerify
