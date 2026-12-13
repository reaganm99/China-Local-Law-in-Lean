import Std

/- 《乌鲁木齐市城市道路照明设施管理条例》
乌鲁木齐市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288213443b2f
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市道路照明设施管理条例»

/- 原文
第二十条　违反本条例应当给予行政处罚的其他行为，由有关行政管理部门依法予以处罚。
-/

/- 其他违法的行政处罚归属。违反本条例且依法应受行政处罚的其他行为，由有权行政管理部门处罚 -/
def otherLightingViolationsPenalty (otherOrdinanceViolation legallyPunishable competentAdministration : Bool) : Bool :=
  otherOrdinanceViolation && legallyPunishable && competentAdministration

theorem otherLightingViolationsPenaltyBoundary :
    otherLightingViolationsPenalty true true true = true ∧ otherLightingViolationsPenalty true true false = false := by decide

example : otherLightingViolationsPenalty true true true = true := by decide
example : otherLightingViolationsPenalty true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市城市道路照明设施管理条例»
