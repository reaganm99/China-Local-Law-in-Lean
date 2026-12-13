import Std

/- 《菏泽市大气污染防治条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市大气污染防治条例»

/- 原文
第十条　企业事业单位和其他生产经营者排放的大气污染物，不得超过核定的大气污染物总量控制指标和规定的排放标准。
-/

/- 生产经营者排放的大气污染物。排放同时不得超过核定的总量控制指标和规定的排放标准。 -/
def meetsAirEmissionLimits (total totalLimit measured standardLimit : Nat) : Bool :=
  decide (total ≤ totalLimit ∧ measured ≤ standardLimit)

theorem emissionsAtBothLimits : meetsAirEmissionLimits 70 70 12 12 = true := by decide

example : meetsAirEmissionLimits 71 70 12 12 = false := by decide
example : meetsAirEmissionLimits 70 70 13 12 = false := by decide

/- 原文
第十二条　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，负有大气环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。
-/

/- 违法排放时的行政查封、扣押裁量。违法排放并且存在严重污染的实害或风险，或有关证据有灭失、隐匿风险时，主管部门可以依法查封、扣押。 -/
def airEnforcementTrigger
    (unlawful serious actualRisk evidenceLoss evidenceConcealment : Bool) : Bool :=
  unlawful && (serious || actualRisk || evidenceLoss || evidenceConcealment)

theorem concealmentRiskCanTriggerMeasures :
    airEnforcementTrigger true false false false true = true := by decide

example : airEnforcementTrigger true false true false false = true := by decide
example : airEnforcementTrigger false true true true true = false := by decide
example : airEnforcementTrigger true false false false false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市大气污染防治条例»
