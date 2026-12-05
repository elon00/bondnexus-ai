import LeanVerify.Transitions
namespace LeanVerify
def bondnexus_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= bondnexus_aiQuotaCap
end LeanVerify
