import LeanVerify.Correctness
namespace LeanVerify
def custodix_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodix_gateMint custodix_gateInit 2 (2 * custodix_gateUnitCostWei)).isSome = true := by decide
example : custodix_gateMint { custodix_gateInit with locked := 2 } 1 custodix_gateUnitCostWei = none := by decide
example : custodix_gateAcceptOwner custodix_gateInit 0 = none := by decide
end LeanVerify
