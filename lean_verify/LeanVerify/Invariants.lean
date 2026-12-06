import LeanVerify.Transitions
namespace LeanVerify
def john_bardeen_aiCurvePrice (supply : Nat) : Nat :=
  john_bardeen_aiInitialPrice + john_bardeen_aiSlope * supply
end LeanVerify
