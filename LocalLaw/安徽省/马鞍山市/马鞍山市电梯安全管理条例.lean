import Std

/- 《马鞍山市电梯安全管理条例》
国家库镜像公布日 2023-04-12，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
从接到电梯困人报告起计，城区范围内的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。
-/

namespace LocalLaw.«安徽省».«马鞍山市».«电梯到场时间»

/- 原文 · 第二十八条（全文）
第二十八条　电梯维护保养单位接到电梯困人报告应当及时到达现场实施救援，城区范围内到达时间不得超过三十分钟，其他区域不得超过一小时。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«安徽省».«马鞍山市».«电梯到场时间»
