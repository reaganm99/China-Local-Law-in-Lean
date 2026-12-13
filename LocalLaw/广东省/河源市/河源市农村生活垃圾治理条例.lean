import Std

/- 《河源市农村生活垃圾治理条例》
河源市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
-/

namespace LocalLaw.«广东省».«河源市».«河源市农村生活垃圾治理条例»

/- 原文
第三条　农村生活垃圾治理遵循政府主导、属地管理、城乡统筹、社会参与、分类处理的原则，促进农村生活垃圾减量化、资源化、无害化。
-/

/- 治理原则。治理遵循政府主导、属地管理、城乡统筹、社会参与、分类处理 -/
def meetsRuralWasteGovernancePrinciples
    (governmentLed territorialManagement urbanRuralCoordination publicParticipation sortedTreatment : Bool) : Bool :=
  governmentLed && territorialManagement && urbanRuralCoordination && publicParticipation && sortedTreatment

theorem governanceRequiresSorting :
    meetsRuralWasteGovernancePrinciples true true true true false = false := by decide

example : meetsRuralWasteGovernancePrinciples true true true true true = true := by decide
example : meetsRuralWasteGovernancePrinciples true false true true true = false := by decide

end LocalLaw.«广东省».«河源市».«河源市农村生活垃圾治理条例»
