import Std

/- 《朝阳市气象灾害防御条例》
国家库镜像公布日 2025-12-09，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
市、县（市）区人民政府、有关部门每年至少组织一次有针对性的气象灾害隐患专项排查。
-/

namespace LocalLaw.«辽宁省».«朝阳市».«气象灾害专项排查»

/- 原文 · 第十四条（全文）
第十四条　本市建立气象灾害隐患定期排查制度。
市、县（市）区人民政府、有关部门应当结合本行政区域的气象灾害种类和特点，每年至少组织开展一次有针对性的气象灾害隐患专项排查，并采取科学有效措施进行隐患治理，避免和减轻气象灾害的影响。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«辽宁省».«朝阳市».«气象灾害专项排查»
