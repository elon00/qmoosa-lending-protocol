import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_lending_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_lending_protocolMint qmoosa_lending_protocolInit 2 (2 * qmoosa_lending_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_lending_protocolMint { qmoosa_lending_protocolInit with locked := 2 } 1 qmoosa_lending_protocolUnitCostWei = none := by decide
example : qmoosa_lending_protocolAcceptOwner qmoosa_lending_protocolInit 0 = none := by decide
end LeanVerify
