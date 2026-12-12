import Std

/- 《绍兴市市容和环境卫生管理规定》
绍兴市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市市容和环境卫生管理规定»

/- 原文
第四条　本规定的行政处罚以及与行政处罚相关的行政强制等职权，除本规定有特别规定的外，依法由综合行政执法部门实施。
-/

/- 第四条综合行政执法部门的一般管辖。本规定的行政处罚及其相关行政强制等职权，除本规定另有特别规定，依法由综合行政执法部门实施 -/
inductive EnforcementPower where
  | penaltyUnderProvisions
  | coercionRelatedToPenalty
  | other

def article4GeneralAssignment (power : EnforcementPower) (specialProvision : Bool) : Bool :=
  match power with
  | .penaltyUnderProvisions | .coercionRelatedToPenalty => !specialProvision
  | .other => false

theorem generalEnforcementAssignment (power : EnforcementPower) (specialProvision : Bool) :
    article4GeneralAssignment power specialProvision = true ↔
      (power = .penaltyUnderProvisions ∨ power = .coercionRelatedToPenalty) ∧
        specialProvision = false := by
  cases power <;> cases specialProvision <;> simp [article4GeneralAssignment]

example : article4GeneralAssignment .penaltyUnderProvisions false = true := by decide
example : article4GeneralAssignment .coercionRelatedToPenalty false = true := by decide
example : article4GeneralAssignment .coercionRelatedToPenalty true = false := by decide
example : article4GeneralAssignment .other false = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市市容和环境卫生管理规定»
