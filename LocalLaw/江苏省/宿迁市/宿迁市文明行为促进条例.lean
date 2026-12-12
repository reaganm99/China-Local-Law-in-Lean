import Std

/- 《宿迁市文明行为促进条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市文明行为促进条例»

/- 原文
第三十五条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和有关部门、单位不履行文明行为促进工作职责予以投诉、举报。
有关部门应当依托政务咨询投诉举报平台，建立不文明行为投诉、举报工作机制，受理不文明行为的投诉、举报。
-/

/- 第二款投诉举报受理。对违反条例的不文明行为提出投诉或举报，由有关部门依托政务咨询投诉举报平台建立机制并受理 -/
def platformIntakeRequired (coveredConduct complaint report : Bool) : Bool :=
  coveredConduct && (complaint || report)

theorem platformIntakeRequiresCoveredConduct (complaint report : Bool) :
    platformIntakeRequired false complaint report = false := by
  rfl

example : platformIntakeRequired true true false = true := by decide
example : platformIntakeRequired true false true = true := by decide
example : platformIntakeRequired false true false = false := by decide
example : platformIntakeRequired true false false = false := by decide

/- 原文
第四十二条　因违反本条例规定应当受到行政处罚的违法行为人，申请参加并按照要求完成行政执法部门安排的社会服务的，行政执法部门可以依法从轻、减轻处罚或者不予处罚。
-/

/- 社会服务后的裁量门槛。因违反本条例应受行政处罚且本人申请参加，并按要求完成行政执法部门安排的社会服务的，可以依法从轻、减轻或者不予处罚 -/
def socialServiceDiscretionEligible
    (punishableUnderOrdinance applied arrangedByEnforcement completedAsRequired : Bool) : Bool :=
  punishableUnderOrdinance && applied && arrangedByEnforcement && completedAsRequired

theorem socialServiceDiscretionConditions
    (punishableUnderOrdinance applied arrangedByEnforcement completedAsRequired : Bool) :
    socialServiceDiscretionEligible punishableUnderOrdinance applied
      arrangedByEnforcement completedAsRequired = true ↔
    punishableUnderOrdinance = true ∧ applied = true ∧
      arrangedByEnforcement = true ∧ completedAsRequired = true := by
  simp [socialServiceDiscretionEligible, Bool.and_eq_true, and_assoc]

example : socialServiceDiscretionEligible true true true true = true := by decide
example : socialServiceDiscretionEligible true true false true = false := by decide
example : socialServiceDiscretionEligible true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市文明行为促进条例»
