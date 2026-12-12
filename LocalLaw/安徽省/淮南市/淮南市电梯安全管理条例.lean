import Std

/- 《淮南市电梯安全管理条例》
国家库镜像公布日 2022-08-09，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
从接到电梯困人故障报告起计，城区范围内的到场时限为三十分钟，其他区域一般不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。其他区域仅核对通常标准，特殊情形返回 none。
-/

namespace LocalLaw.«安徽省».«淮南市».«电梯到场时间»

/- 原文 · 第二十一条（全文）
第二十一条　除不可抗力外，维护保养单位接到电梯困人故障报告后，城区范围内不超过三十分钟，其他区域一般不超过一小时到达现场实施救援。
-/
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) (ordinary : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false true = some 1800 := by decide
example : deadline false false true = some 3600 := by decide
example : deadline true true true = none := by decide
example : deadline false false false = none := by decide

end LocalLaw.«安徽省».«淮南市».«电梯到场时间»
