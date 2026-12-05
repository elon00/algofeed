import LeanVerify.Transitions
namespace LeanVerify
def algofeedWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= algofeedQuotaCap
end LeanVerify
