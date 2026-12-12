import Std

/- 《广东省保税区管理条例》
广东省人民代表大会常务委员会 · 索引公布日 2002-09-02
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
-/

namespace LocalLaw.«广东省».«本级».«广东省保税区管理条例»

/- 原文
第八条　在保税区设立企业或者机构，应当向管委会提出申请，经审查同意后，到设于保税区的工商行政管理部门申请办理工商注册登记手续。
企业应当在领取营业执照后按照规定办理海关、检验检疫、税务、外汇管理等注册登记手续。
-/

/- 保税区内设立企业或机构。设立申请经管委会审查同意后，方进入区内工商注册登记申请步骤。 -/
def mayApplyForRegistration (appliedToCommittee committeeApproved : Bool) : Bool :=
  appliedToCommittee && committeeApproved

theorem committeeApprovalRequiredForRegistrationApplication (appliedToCommittee : Bool) :
    mayApplyForRegistration appliedToCommittee false = false := by
  cases appliedToCommittee <;> rfl

example : mayApplyForRegistration true true = true := by decide
example : mayApplyForRegistration true false = false := by decide
example : mayApplyForRegistration false true = false := by decide

/- 原文
第九条　原材料来自境外、制成品销往境外的加工项目，在保税区内不受限制，但国家产业政策禁止的除外。
-/

/- 保税区内的境外原料加工项目。原材料来自境外且成品销往境外的加工项目适用本条不受限制的规则，国家产业政策禁止的项目除外。 -/
def unrestrictedProcessing (foreignMaterials exportedProducts policyProhibited : Bool) : Bool :=
  foreignMaterials && exportedProducts && !policyProhibited

theorem prohibitedProjectExcludedFromUnrestrictedProcessing :
    unrestrictedProcessing true true true = false := by decide

example : unrestrictedProcessing true true false = true := by decide
example : unrestrictedProcessing false true false = false := by decide
example : unrestrictedProcessing true false false = false := by decide

end LocalLaw.«广东省».«本级».«广东省保税区管理条例»
