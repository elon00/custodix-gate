-- Grounded in custodix-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodix_gateUnitCostWei : Nat := 100000
def custodix_gateMaxCap : Nat := 10000
def custodix_gateDecimals : Nat := 18
inductive CustodixGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
