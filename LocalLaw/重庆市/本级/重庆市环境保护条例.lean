import Std

/- 《重庆市环境保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市环境保护条例»

/- 原文
第四十一条　对责任人不明的放射性同位素、放射性废物、危险废物，由当地区县（自治县）人民政府核实后负责处置。
-/

/- 责任人不明的处置职责。责任人不明的法定放射性物质和危险废物，由当地县级政府核实后负责处置。 -/
def unassignedHazardousWasteAdministration (coveredRadioactiveOrHazardousWaste responsiblePersonUnknown localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal : Bool) : Bool :=
  !(coveredRadioactiveOrHazardousWaste && responsiblePersonUnknown) || (localCountyGovernmentVerifies && localCountyGovernmentResponsibleForDisposal)
theorem unassignedHazardousWasteAdministrationRequired (localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal : Bool) :
    unassignedHazardousWasteAdministration true true localCountyGovernmentVerifies localCountyGovernmentResponsibleForDisposal = true ↔ localCountyGovernmentVerifies = true ∧ localCountyGovernmentResponsibleForDisposal = true := by
  simp [unassignedHazardousWasteAdministration, Bool.and_eq_true]
example : unassignedHazardousWasteAdministration true true true true = true := by decide
example : unassignedHazardousWasteAdministration true true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市环境保护条例»
