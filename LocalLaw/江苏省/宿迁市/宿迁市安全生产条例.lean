import Std

/- 《宿迁市安全生产条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2023-06-13，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市安全生产条例»

/- 原文
第二十三条　生产经营单位应当按照国家规定提取和使用安全生产费用，确保本单位应当具备的安全生产条件所必需的资金投入，专项用于保障和改善安全生产条件，并将安全生产费用纳入年度生产经营计划和财务预算，不得挪作他用，并对由于安全生产所必需的资金投入不足导致的后果承担责任。
-/

/- 年度计划与预算。安全生产费用应同时纳入年度生产经营计划和财务预算，不得挪作他用。 -/
def safetyBudgetCompliant (inAnnualPlan inBudget diverted : Bool) : Bool :=
  inAnnualPlan && inBudget && !diverted

theorem diversionDefeatsBudgetCompliance (inAnnualPlan inBudget : Bool) :
    safetyBudgetCompliant inAnnualPlan inBudget true = false := by
  cases inAnnualPlan <;> cases inBudget <;> decide

example : safetyBudgetCompliant true true false = true := by decide
example : safetyBudgetCompliant true false false = false := by decide
example : safetyBudgetCompliant true true true = false := by decide

/- 原文
第二十九条　未经依法取得土地、规划建设等许可，或者擅自改扩建、变动承重结构的自建房，不得用于生产经营活动。
经营性自建房改建、扩建应当依法办理规划、建设等审批手续，并按照有关法律法规和工程建设标准进行设计和施工，经竣工验收合格后方可使用。
-/

/- 经营性自建房改扩建后的使用条件。经营性自建房改建、扩建后使用须依法审批、依规设计施工并通过竣工验收。 -/
def alteredPremisesUseConditions (approved compliantWork accepted : Bool) : Bool :=
  approved && compliantWork && accepted

theorem useAfterAlterationRequiresAcceptance (approved compliantWork : Bool) :
    alteredPremisesUseConditions approved compliantWork false = false := by
  cases approved <;> cases compliantWork <;> decide

example : alteredPremisesUseConditions true true true = true := by decide
example : alteredPremisesUseConditions true true false = false := by decide
example : alteredPremisesUseConditions false true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市安全生产条例»
