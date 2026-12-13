import Std

/- 《榆林市统万城遗址保护条例》
榆林市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市统万城遗址保护条例»

/- 原文
第十四条　在统万城遗址保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法报经批准，并保证统万城遗址的安全。
-/

/- 统万城遗址保护范围内的建设工程。文物保护工程以外的建设工程原则上禁止。特殊情况确需进行的，必须依法获批并保证遗址安全。 -/
def passesConstructionRestriction (insideProtectedArea heritageConservation
    exceptionalNeed lawfulApproval siteSafetyGuaranteed : Bool) : Bool :=
  !insideProtectedArea || heritageConservation ||
    (exceptionalNeed && lawfulApproval && siteSafetyGuaranteed)

theorem approvalRequiredForOtherConstruction (exceptionalNeed safety : Bool) :
    passesConstructionRestriction true false exceptionalNeed false safety = false := by
  simp [passesConstructionRestriction]

example : passesConstructionRestriction true false true true true = true := by decide
example : passesConstructionRestriction true false true true false = false := by decide
example : passesConstructionRestriction true true false false false = true := by decide
example : passesConstructionRestriction true false false true true = false := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市统万城遗址保护条例»
