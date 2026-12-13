import Std

/- 《吐鲁番市葡萄干质量管理条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市葡萄干质量管理条例»

/- 原文
第十条　任何单位和个人不得违反有关法律、法规的规定向葡萄种植地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质
-/

/- 葡萄种植地污染禁令。单位或个人违反法律法规向葡萄种植地排放或倾倒所列废弃物、污染物的，触发本条禁令。 -/
def vineyardDischargeProhibited (vineyardDestination coveredDischarge contraryToLaw : Bool) : Bool :=
  vineyardDestination && coveredDischarge && contraryToLaw

theorem vineyardDestinationRequired (coveredDischarge contraryToLaw : Bool) :
    vineyardDischargeProhibited false coveredDischarge contraryToLaw = false := rfl

example : vineyardDischargeProhibited true true true = true := by decide
example : vineyardDischargeProhibited true true false = false := by decide

/- 原文
第三十条　违反本条例规定应当给予处罚的其他行为，依照有关法律、法规执行。
-/

/- 其他应罚行为的依据。其他违反本条例且应当处罚的行为依照有关法律法规执行。 -/
def applyRelevantPenaltyLaw (otherOrdinanceViolation punishable : Bool) : Bool :=
  otherOrdinanceViolation && punishable

theorem requiresPunishableViolation (violation : Bool) :
    applyRelevantPenaltyLaw violation false = false := by
  cases violation <;> decide

example : applyRelevantPenaltyLaw true true = true := by decide
example : applyRelevantPenaltyLaw true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市葡萄干质量管理条例»
