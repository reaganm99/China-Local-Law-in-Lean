import Std

/- 《延安市行政审批中介服务规定》
延安市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
-/

namespace LocalLaw.«陕西省».«延安市».«延安市行政审批中介服务规定»

/- 原文
第三条　本规定所称行政审批中介服务（以下简称中介服务），是指审批部门在行政审批过程中，根据法律法规或者国务院决定要求申请人委托企业、事业单位、社会组织等机构（以下统称中介服务机构）开展的作为行政审批办理条件的有偿服务，包括各类技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、试验等。
-/

/- 中介服务定义。在审批过程中，审批部门依据法律法规或国务院决定要求申请人委托中介服务机构办理，并作为审批条件的有偿服务属于所称中介服务 -/
inductive ApprovalBasis where
  | lawOrRegulation | stateCouncilDecision | other

def isApprovalIntermediaryService
    (withinApproval requiredByDepartment applicantCommissionsInstitution approvalCondition paid : Bool)
    (basis : ApprovalBasis) : Bool :=
  paid && withinApproval && requiredByDepartment && applicantCommissionsInstitution &&
    approvalCondition && (match basis with
      | .lawOrRegulation | .stateCouncilDecision => true
      | .other => false)

theorem unpaidServiceExcluded (withinApproval required commission condition : Bool)
    (basis : ApprovalBasis) :
    isApprovalIntermediaryService withinApproval required commission condition false basis =
      false := by rfl

example : isApprovalIntermediaryService true true true true true .stateCouncilDecision =
    true := by decide
example : isApprovalIntermediaryService true true true false true .lawOrRegulation =
    false := by decide

end LocalLaw.«陕西省».«延安市».«延安市行政审批中介服务规定»
