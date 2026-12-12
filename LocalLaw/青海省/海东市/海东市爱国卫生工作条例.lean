import Std

/- 《海东市爱国卫生工作条例》
国家库镜像公布日 2023-10-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
本条所列组织每月至少开展一次周末卫生活动。
-/

namespace LocalLaw.«青海省».«海东市».«周末卫生活动»

/- 原文 · 第十五条（全文）
第十五条　本市行政区域内的机关、团体、驻军部队、学校、企事业单位和其他组织每月至少开展一次周末卫生活动。
-/

/-- 以一个自然月为周期，仅统计对同一适用对象符合本条要求的次数。 -/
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

end LocalLaw.«青海省».«海东市».«周末卫生活动»
