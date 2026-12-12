import Std

/- 《南通市科技创新促进条例》
南通市人民代表大会常务委员会 · 索引公布日 2023-12-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
-/

namespace LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例»

/- 原文
第四十九条　市、县（市、区）人民政府应当对在科技创新活动中做出突出贡献的单位和个人，按照规定给予奖励。
鼓励国内外的组织和个人设立科学技术奖项，对科技创新活动予以奖励。
-/

/- 第一款依规定奖励。科技创新活动中的突出贡献与规定条件共同作为奖励判断的输入。 -/
def innovationReward (outstandingContribution prescribedConditionsMet : Bool) : Bool :=
  outstandingContribution && prescribedConditionsMet

theorem rewardConditions (outstandingContribution prescribedConditionsMet : Bool) :
    innovationReward outstandingContribution prescribedConditionsMet = true ↔
      outstandingContribution = true ∧ prescribedConditionsMet = true := by
  cases outstandingContribution <;> cases prescribedConditionsMet <;> decide

example : innovationReward true true = true := by decide
example : innovationReward false true = false := by decide
example : innovationReward true false = false := by decide

/- 原文
第五十四条　科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但由于客观原因未达到预期目标的，经立项部门组织认定，可以按照规定免除相关责任，不影响其绩效考核、评先评优、职务职级晋升、职称评聘和表彰奖励。
-/

/- 探索性、高风险科技创新活动的责任豁免。以科技人员为适用主体，判断依法履职、勤勉尽责、因客观原因未达预期目标及立项部门组织认定等条件。 -/
def eligibleForInnovationExemption
    (exploratory highRisk lawful diligent objectivelyMissedTarget recognizedByInitiatingDepartment : Bool) : Bool :=
  exploratory && highRisk && lawful && diligent &&
    objectivelyMissedTarget && recognizedByInitiatingDepartment

theorem recognitionRequired (exploratory highRisk lawful diligent objectivelyMissedTarget : Bool) :
    eligibleForInnovationExemption exploratory highRisk lawful diligent objectivelyMissedTarget false = false := by
  simp [eligibleForInnovationExemption]

example : eligibleForInnovationExemption true true true true true true = true := by decide
example : eligibleForInnovationExemption true true true true true false = false := by decide
example : eligibleForInnovationExemption true true true true false true = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市科技创新促进条例»
