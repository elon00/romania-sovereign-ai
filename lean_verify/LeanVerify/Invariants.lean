import LeanVerify.Transitions
namespace LeanVerify
def romania_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= romania_sovereign_aiQuotaCap
end LeanVerify
