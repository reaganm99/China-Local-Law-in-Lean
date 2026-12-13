import Std

/- 《乌鲁木齐市城乡规划管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2023-06-16，施行日 2023-06-16
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城乡规划管理条例»

/- 原文
第九条　在城市规划建成区内镇总体规划、乡规划、村规划不单独编制，纳入城市规划统一管理。
-/

/- 建成区规划的统一管理。城市规划建成区内的镇总体规划、乡规划和村规划纳入统一管理且不单编 -/
inductive LocalPlanKind where
  | townGeneral | township | village

inductive LocalPlanTreatment where
  | integratedWithoutSeparatePreparation | outsideArticleScope
  deriving DecidableEq

def localPlanTreatment
    (_kind : LocalPlanKind) (inBuiltUpArea : Bool) : LocalPlanTreatment :=
  if inBuiltUpArea then .integratedWithoutSeparatePreparation else .outsideArticleScope

theorem built_up_village_plan_integrated :
    localPlanTreatment .village true = .integratedWithoutSeparatePreparation := rfl

example : localPlanTreatment .townGeneral true = .integratedWithoutSeparatePreparation := rfl
example : localPlanTreatment .township false ≠ .integratedWithoutSeparatePreparation := by decide

/- 原文
第五十三条　违反本条例规定应当给予行政处罚的其他行为，由有关部门依照有关法律法规予以处罚。
-/

/- 其他违规行为行政处罚的转致。本条例规定以外的具体处罚仍由有关部门依有关法律法规作出，前提是其他违规行为依法应受行政处罚 -/
def otherPlanningViolationSanctionTriggered
    (otherViolation legallyPunishable : Bool) : Bool :=
  otherViolation && legallyPunishable

theorem no_other_penalty_without_legal_basis (violation : Bool) :
    otherPlanningViolationSanctionTriggered violation false = false := by
  cases violation <;> rfl

example : otherPlanningViolationSanctionTriggered true true = true := rfl
example : otherPlanningViolationSanctionTriggered false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城乡规划管理条例»
