import LeanVerify.Transitions
namespace LeanVerify
def tunisia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= tunisia_sovereign_aiQuotaCap
end LeanVerify
