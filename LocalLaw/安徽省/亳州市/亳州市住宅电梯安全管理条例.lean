import Std

/- 《亳州市住宅电梯安全管理条例》
国家库镜像公布日 2025-07-22，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
从接到电梯困人报告或者调度指令起计，城市建成区的到场时限为三十分钟，其他区域不超过一小时。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。本条明确排除不可抗力，相关事实由外部认定。
-/

namespace LocalLaw.«安徽省».«亳州市».«电梯到场时间»

/- 原文 · 第九条（全文）
第九条　住宅电梯维护保养单位应当对其维护保养电梯的安全性能负责，遵守下列规定：
（一）按照法律法规和电梯安全技术规范规定的相关要求制定住宅电梯维护保养方案，实施住宅电梯维护保养，真实填写维护保养记录；
（二）进行现场作业时，持证作业人员不得少于一人，并采取必要的安全防护措施；
（三）发现住宅电梯存在安全隐患且不能当场排除的，应当及时告知电梯使用单位暂停使用电梯，并提出处理建议；发现严重事故隐患的，及时向市场监督管理部门报告；
（四）制定应急救援预案，应急救援电话保持二十四小时实时有效应答，接到电梯困人报告或者调度指令后，应当立即派出维护保养人员赶赴现场实施救援，除不可抗力外，城市建成区抵达时间不得超过三十分钟，其他区域不得超过一小时；
（五）法律、法规和安全技术规范规定的其他规定。
-/
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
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

end LocalLaw.«安徽省».«亳州市».«电梯到场时间»
