import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二十四条（节选）　每年三月五日至三月十一日为志愿服务活动宣传周
按起止月日核对年度区间
-/
def annualPeriod_11dc18d790f9_24 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 305 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 0) * 10000 + 311)
theorem rule_11dc18d790f9_24 (sy y m d : Nat) :
    annualPeriod_11dc18d790f9_24 sy y m d = true ↔
    sy * 10000 + 305 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 0) * 10000 + 311 := by
  simp [annualPeriod_11dc18d790f9_24]
example : annualPeriod_11dc18d790f9_24 2020 2020 3 5 = true := by decide
example : annualPeriod_11dc18d790f9_24 2020 2020 3 11 = true := by decide
example : annualPeriod_11dc18d790f9_24 2020 2019 12 31 = false := by decide
example : annualPeriod_11dc18d790f9_24 2020 2021 1 1 = false := by decide

end LocalLaw.Supplement
