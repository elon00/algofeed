import LeanVerify.Correctness
namespace LeanVerify
def algofeedInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (algofeedExecute algofeedInitNode 101 5 true).isSome = true := by decide
example : algofeedExecute algofeedInitNode 101 5 false = none := by decide
example : algofeedExecute { algofeedInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
