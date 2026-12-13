import Std

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省县级人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第七条　街道人大工委主任负责召集并主持街道人大工委会议，落实街道人大工委会议通过的事项，处理街道人大工委的日常工作。街道人大工委副主任协助主任工作。
-/

/- 主任与副主任工作分工。主任负责召集并主持会议、落实会议通过事项、处理日常工作，副主任协助主任 -/
def dutiesPerformed (convened chaired implementedDecisions handledDailyWork deputyAssisted : Bool) : Bool :=
  convened && chaired && implementedDecisions && handledDailyWork && deputyAssisted

theorem conveningWithoutChairingFails (implementedDecisions handledDailyWork deputyAssisted : Bool) :
    dutiesPerformed true false implementedDecisions handledDailyWork deputyAssisted = false := by
  simp [dutiesPerformed]

example : dutiesPerformed true true true true true = true := by decide
example : dutiesPerformed true true true true false = false := by decide

/- 原文
第十六条　街道人大工委的工作经费，列入县级财政预算，专款专用。
-/

/- 街道人大工委工作经费。工作经费同时须列入县级财政预算和专款专用 -/
def fundingCompliant (inCountyBudget usedOnlyForDesignatedPurpose : Bool) : Bool :=
  inCountyBudget && usedOnlyForDesignatedPurpose

theorem budgetedFundsStillEarmarked (usedOnlyForDesignatedPurpose : Bool) :
    fundingCompliant true usedOnlyForDesignatedPurpose = usedOnlyForDesignatedPurpose := by
  rfl

example : fundingCompliant true true = true := by decide
example : fundingCompliant false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省县级人民代表大会常务委员会街道工作委员会工作条例»
