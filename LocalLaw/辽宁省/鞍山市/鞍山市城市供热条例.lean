import Std

/-
《鞍山市城市供热条例》 · 2024年5月20日公布，2024年7月1日施行
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
-/

namespace LocalLaw.«辽宁省».«鞍山市».«城市供热»

/- 原文 · 第十二条（全条）
第十二条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）昼夜温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。
非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
-/

/- 只考察住宅的卧室和起居室。室温以十分之一摄氏度为单位。
单次读数达到最低温度并不能证明昼夜达标。 -/
def belowMinimum (heatingSeason forceMajeure userCause : Bool) (temperature : Int) : Prop :=
  heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ ¬ (180 ≤ temperature)

theorem below_minimum_iff (heatingSeason forceMajeure userCause : Bool) (temperature : Int) :
    belowMinimum heatingSeason forceMajeure userCause temperature ↔
      heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ temperature < 180 := by
  simp [belowMinimum]

example : belowMinimum true false false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false false 180 := by simp [belowMinimum]
example : ¬ belowMinimum true true false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false true 179 := by simp [belowMinimum]
example : ¬ belowMinimum false false false 179 := by simp [belowMinimum]

end LocalLaw.«辽宁省».«鞍山市».«城市供热»
