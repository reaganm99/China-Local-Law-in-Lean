import Std

/- 《七台河市文明行为促进条例》
国家库镜像公布日 2020-12-29，施行日 2021-03-05
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
全市各类学校每年至少开展一次条文所列主题教育活动。
-/

namespace LocalLaw.«黑龙江省».«七台河市».«学校主题教育»

/- 原文 · 第十条（全文）
第十条　全市各类学校每年至少开展一次"抗联精神、矿工精神、冠军精神"主题教育活动。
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

end LocalLaw.«黑龙江省».«七台河市».«学校主题教育»
