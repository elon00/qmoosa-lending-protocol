import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_lending_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_lending_protocolMint st amt val = none := by
  simp [qmoosa_lending_protocolMint, hLock]

theorem qmoosa_lending_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_lending_protocolUnitCostWei) : qmoosa_lending_protocolMint st amt val = none := by
  unfold qmoosa_lending_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_lending_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_lending_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_lending_protocolAcceptOwner]
end LeanVerify
