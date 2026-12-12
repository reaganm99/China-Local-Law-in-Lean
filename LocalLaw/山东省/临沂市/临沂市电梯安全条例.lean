import Std

/- 《临沂市电梯安全条例》
国家库镜像公布日 2025-07-31，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
从接到电梯安全应急处置平台调度指令起计，城区范围内的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«山东省».«临沂市».«电梯到场时间»

/- 原文 · 第三十条（全文）
第三十条　电梯维护保养单位应当服从电梯安全应急处置平台的指挥调度。除不可抗力外，电梯维护保养单位接到电梯安全应急处置平台调度指令后，城区范围内应当在三十分钟内、其他区域在一小时内到达现场。
现场救援完成后，电梯维护保养单位应当及时向电梯安全应急处置平台报告救援情况。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide

end LocalLaw.«山东省».«临沂市».«电梯到场时间»
