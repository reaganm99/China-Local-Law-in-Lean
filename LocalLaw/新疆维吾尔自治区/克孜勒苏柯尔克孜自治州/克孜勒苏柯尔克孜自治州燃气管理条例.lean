import Std

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2025-10-27，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州燃气管理条例»

/- 原文
第七条　自治州、县（市）人民政府住房和城乡建设主管部门应当会同相关部门，依法编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气管理部门备案。
-/

/- 发展规划的批准、实施与备案。以批准与组织实施的事件先后顺序及向上一级燃气管理部门备案的状态核验规划流程。 -/
def developmentPlanProcedureMet
    (approvalStep implementationStep : Nat) (filedWithSuperiorGasDepartment : Bool) : Prop :=
  approvalStep < implementationStep ∧ filedWithSuperiorGasDepartment = true

theorem filingDoesNotCurePrematureImplementation
    (approvalStep implementationStep : Nat) (premature : implementationStep ≤ approvalStep) :
    ¬ developmentPlanProcedureMet approvalStep implementationStep true := by
  intro met
  exact (Nat.not_lt_of_ge premature) met.1

example : developmentPlanProcedureMet 1 2 true := by
  unfold developmentPlanProcedureMet
  decide
example : ¬ developmentPlanProcedureMet 1 2 false := by
  unfold developmentPlanProcedureMet
  decide

/- 原文
第二十条　县（市）人民政府应当建立燃气救助资金，对优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体，可以给予燃气费用补助，具体办法由县（市）人民政府制定。
-/

/- 燃气费用补助的对象范围。以优抚对象、低保家庭和其他特殊困难群体三类之一判断是否属于可以给予费用补助的对象。 -/
def withinSubsidyRecipientScope
    (preferentialTreatment minimumLivingAllowance otherSpecialHardship : Bool) : Bool :=
  preferentialTreatment || minimumLivingAllowance || otherSpecialHardship

theorem otherSpecialHardshipSuffices (preferentialTreatment minimumLivingAllowance : Bool) :
    withinSubsidyRecipientScope preferentialTreatment minimumLivingAllowance true = true := by
  simp [withinSubsidyRecipientScope]

example : withinSubsidyRecipientScope false false true = true := by decide
example : withinSubsidyRecipientScope false false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州燃气管理条例»
