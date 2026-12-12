import Std

/-
《舟山市电梯安全管理条例》 · 2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准，7月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
-/

namespace LocalLaw.«舟山市».«电梯»

/- 原文 · 第二十九条
第二十九条　电梯维护保养单位应当实行二十四小时值班制度，除不可抗力外，应当在接到电梯困人故障报告或调度指令后三十分钟内到达现场实施救援，并及时向电梯安全应急处置指挥平台报告应急救援情况。
电梯维护保养单位未设立维护保养点的，应当指定应急救援人员，或者与设立维护保养点的其他电梯维护保养单位以及电梯使用单位签订互助救援协议。协议应当明确三方的应急救援责任和义务。
-/

/- 第二十九条第一款。不可抗力由外部认定。起点已确定，seconds 为到场实施救援
所用的整数秒数。只判断是否超出本款的到场时限，不判断其他救援、值班及报告义务。
原文对照 https://www.zstj.org.cn/page136?article_id=513 -/
def late (report dispatch forceMajeure : Prop) (seconds : Nat) : Prop :=
  (report ∨ dispatch) ∧ ¬ forceMajeure ∧ 30 * 60 < seconds

theorem dispatchAlone (forceMajeure : Prop) (seconds : Nat) :
    late False True forceMajeure seconds ↔ ¬ forceMajeure ∧ 1800 < seconds := by
  simp [late]

example : late False True False 1801 := by simp [late]
example : ¬ late False True False 1800 := by simp [late]
example : ¬ late False True True 1801 := by simp [late]

end LocalLaw.«舟山市».«电梯»
