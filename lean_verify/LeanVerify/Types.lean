-- Grounded in qmoosa-lending-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_lending_protocolUnitCostWei : Nat := 100000
def qmoosa_lending_protocolMaxCap : Nat := 10000
def qmoosa_lending_protocolDecimals : Nat := 18
inductive QmoosaLendingProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
