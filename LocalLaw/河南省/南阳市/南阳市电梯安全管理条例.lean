import Std

/- 《南阳市电梯安全管理条例》
国家库镜像公布日 2023-07-14，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
从接到乘客被困报告起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。仅讨论无不可抗力情形，不处理该例外作用范围的解释。
-/

namespace LocalLaw.«河南省».«南阳市».«电梯到场时间»

/- 原文 · 第二十五条（全文）
第二十五条　除不可抗力外，承担法定救援责任的电梯维护保养单位应急救援电话应当保持即时有效应答；接到乘客被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，电梯维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区外的其他区域的，应当在一小时内到达现场。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide

end LocalLaw.«河南省».«南阳市».«电梯到场时间»
