import LeanVerify.Correctness
namespace LeanVerify
def dirgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dirgeMint dirgeInit 2 (2 * dirgeUnitCostWei)).isSome = true := by decide
example : dirgeMint { dirgeInit with locked := 2 } 1 dirgeUnitCostWei = none := by decide
example : dirgeAcceptOwner dirgeInit 0 = none := by decide
end LeanVerify
