import LeanVerify.Correctness
namespace LeanVerify
def tunisia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (tunisia_sovereign_aiExecute tunisia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : tunisia_sovereign_aiExecute tunisia_sovereign_aiInitNode 101 5 false = none := by decide
example : tunisia_sovereign_aiExecute { tunisia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
