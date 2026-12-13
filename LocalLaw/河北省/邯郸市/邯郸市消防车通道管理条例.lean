import Std

/- 《邯郸市消防车通道管理条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2025-06-05，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市消防车通道管理条例»

/- 原文
第十五条　未成立业主委员会且未实行物业管理的住宅小区，由属地乡镇人民政府、街道办事处承担本条例第十四条所规定的消防安全职责。
已成立业主委员会但未实行物业管理的住宅小区，鼓励通过自治或者委托专门机构、组织承担本条例第十四条所规定的消防安全职责。
-/

/- 第一款住宅小区属地行政职责归属。以业主委员会成立状态和物业管理状态确定是否触发属地机关职责 -/
def LocalAssignmentApplies (ownersCommittee propertyManagement : Bool) : Prop :=
  ownersCommittee = false ∧ propertyManagement = false

theorem localAssignmentWithoutManagement (ownersCommittee : Bool) :
    LocalAssignmentApplies ownersCommittee false ↔ ownersCommittee = false := by
  simp [LocalAssignmentApplies]

example : LocalAssignmentApplies false false := by unfold LocalAssignmentApplies; decide
example : ¬ LocalAssignmentApplies false true := by unfold LocalAssignmentApplies; decide

/- 原文
第十八条　任何单位和个人不得占用、堵塞、封闭消防车通道，不得擅自改变消防车通道用途，不得设置妨碍消防车通行和作业、火灾扑救和应急救援的障碍物。
鼓励单位和个人通过12345政务服务便民热线等渠道举报违反本条例的行为。
-/

/- 第二款便民热线举报。条文就违反本条例行为鼓励单位和个人通过便民热线等渠道举报 -/
inductive HotlineReporter where
  | organization
  | individual
  deriving DecidableEq

def EncouragedByHotlineClause (reporter : Option HotlineReporter)
    (isOrdinanceViolation : Bool) : Prop :=
  (reporter = some .organization ∨ reporter = some .individual) ∧ isOrdinanceViolation = true

theorem individualReportingCovered (isOrdinanceViolation : Bool) :
    EncouragedByHotlineClause (some .individual) isOrdinanceViolation ↔
      isOrdinanceViolation = true := by
  simp [EncouragedByHotlineClause]

example : EncouragedByHotlineClause (some .organization) true := by
  unfold EncouragedByHotlineClause
  decide
example : ¬ EncouragedByHotlineClause (some .individual) false := by
  unfold EncouragedByHotlineClause
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市消防车通道管理条例»
