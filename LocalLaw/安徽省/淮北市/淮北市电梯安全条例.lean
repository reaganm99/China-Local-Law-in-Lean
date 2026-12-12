import Std

/- 《淮北市电梯安全条例》
国家库镜像公布日 2018-12-07，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
从接到电梯困人故障报告或者事故通知起计，市区的到场时限为三十分钟，其他区域一般不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。其他区域仅核对通常标准，特殊情形返回 none。
-/

namespace LocalLaw.«安徽省».«淮北市».«电梯到场时间»

/- 原文 · 第四十四条（全文）
第四十四条　维护保养单位接到电梯困人故障报告或者事故通知后，维护保养人员应当及时抵达现场实施救援，市区抵达时间不超过三十分钟，其他地区一般不超过一小时。
现场救援完成后，维护保养单位应当对电梯进行检修，排除故障。
-/
/-- inner 表示位于条文所指的市区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide

end LocalLaw.«安徽省».«淮北市».«电梯到场时间»
