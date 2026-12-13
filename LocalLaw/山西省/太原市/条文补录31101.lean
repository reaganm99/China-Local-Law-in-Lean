import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第九条（节选）　每年十月十五日至次年六月十五日为森林防火期
按起止月日核对年度区间
-/
def annualPeriod_79e935a19015_9 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 1015 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 1) * 10000 + 615)
theorem rule_79e935a19015_9 (sy y m d : Nat) :
    annualPeriod_79e935a19015_9 sy y m d = true ↔
    sy * 10000 + 1015 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 1) * 10000 + 615 := by
  simp [annualPeriod_79e935a19015_9]
example : annualPeriod_79e935a19015_9 2020 2020 10 15 = true := by decide
example : annualPeriod_79e935a19015_9 2020 2021 6 15 = true := by decide
example : annualPeriod_79e935a19015_9 2020 2019 12 31 = false := by decide
example : annualPeriod_79e935a19015_9 2020 2022 1 1 = false := by decide

end LocalLaw.Supplement
