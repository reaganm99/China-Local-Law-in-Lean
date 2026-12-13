import Std

/- 《烟台市海岸带保护条例》
烟台市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市海岸带保护条例»

/- 原文
第二十四条　市、沿海县(市、区)人民政府应当采取措施，控制外来物种入侵，防治有害生物，保护海岸带特有生物种质资源和重要经济生物物种。
-/

/- 海岸带保护的政府职责。市和沿海县（市、区）人民政府均应采取措施履行四项保护职责 -/
inductive Article24Government where
  | city
  | coastalCounty
  | other

structure Article24Measures where
  controlsInvasiveSpecies : Bool
  preventsAndControlsPests : Bool
  protectsEndemicGermplasm : Bool
  protectsImportantEconomicSpecies : Bool

def article24DutyMet (government : Article24Government)
    (measures : Article24Measures) : Bool :=
  match government with
  | .city | .coastalCounty =>
    measures.controlsInvasiveSpecies && measures.preventsAndControlsPests &&
      measures.protectsEndemicGermplasm && measures.protectsImportantEconomicSpecies
  | .other => true

theorem coastalCountyOmissionViolatesDuty (measures : Article24Measures)
    (omission : measures.protectsEndemicGermplasm = false) :
    article24DutyMet .coastalCounty measures = false := by
  simp [article24DutyMet, omission]

example : article24DutyMet .city ⟨true, true, true, true⟩ = true := by decide
example : article24DutyMet .coastalCounty ⟨true, true, true, false⟩ = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市海岸带保护条例»
