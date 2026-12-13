import Std

/- 《丽江市漾弓江流域水生态环境保护条例》
丽江市人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
-/

namespace LocalLaw.«云南省».«丽江市».«丽江市漾弓江流域水生态环境保护条例»

/- 原文
第十一条　漾弓江流域保护以水生态环境质量改善为核心，严格控制氮、磷等重点水污染物进入水体。
-/

/- 流域保护核心与重点水污染物入水控制。保护以水生态环境质量改善为核心，并严格控制氮、磷等重点水污染物进入水体。 -/
def basinProtectionMeetsRequirements
    (qualityImprovementIsCentral nitrogenEntryControlled phosphorusEntryControlled
      otherPriorityPollutantEntryControlled : Bool) : Bool :=
  qualityImprovementIsCentral && nitrogenEntryControlled && phosphorusEntryControlled &&
    otherPriorityPollutantEntryControlled

theorem qualityGoalRequiresDischargeControl
    (nitrogenEntryControlled otherPriorityPollutantEntryControlled : Bool) :
    basinProtectionMeetsRequirements true nitrogenEntryControlled false
      otherPriorityPollutantEntryControlled = false := by
  simp [basinProtectionMeetsRequirements]

example : basinProtectionMeetsRequirements true true true true = true := by decide
example : basinProtectionMeetsRequirements false true true true = false := by decide

end LocalLaw.«云南省».«丽江市».«丽江市漾弓江流域水生态环境保护条例»
