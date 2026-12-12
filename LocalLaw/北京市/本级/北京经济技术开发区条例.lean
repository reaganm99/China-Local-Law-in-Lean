import Std

/-
《北京经济技术开发区条例》 · 1995年4月14日通过，1995年6月1日起施行
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
-/

namespace LocalLaw.«北京市».«经济技术开发区»

/- 原文
第十一条
本市有关部门在开发区设立分支机构，必须经开发区管委会同意，并报市人民政府批准。
-/

-- 适用于本市有关部门在开发区设立分支机构。市政府批准参数表示已报请并获得批准。
@[reducible]
def branchMeetsApprovalRequirements (committeeConsent cityApproval : Bool) : Prop :=
  committeeConsent = true ∧ cityApproval = true

theorem branchRequiresBothApprovals {committeeConsent cityApproval : Bool}
    (h : branchMeetsApprovalRequirements committeeConsent cityApproval) :
    committeeConsent = true ∧ cityApproval = true := h

example : branchMeetsApprovalRequirements true true := by decide
example : ¬ branchMeetsApprovalRequirements true false := by decide
example : ¬ branchMeetsApprovalRequirements false true := by decide

end LocalLaw.«北京市».«经济技术开发区»
