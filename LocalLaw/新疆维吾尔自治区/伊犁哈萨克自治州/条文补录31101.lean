import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十五条（节选）　每年4月1日－6月1日为禁渔期
按起止月日核对年度区间
-/
def annualPeriod_29e59cab8284_15 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 401 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 0) * 10000 + 601)
theorem rule_29e59cab8284_15 (sy y m d : Nat) :
    annualPeriod_29e59cab8284_15 sy y m d = true ↔
    sy * 10000 + 401 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 0) * 10000 + 601 := by
  simp [annualPeriod_29e59cab8284_15]
example : annualPeriod_29e59cab8284_15 2020 2020 4 1 = true := by decide
example : annualPeriod_29e59cab8284_15 2020 2020 6 1 = true := by decide
example : annualPeriod_29e59cab8284_15 2020 2019 12 31 = false := by decide
example : annualPeriod_29e59cab8284_15 2020 2021 1 1 = false := by decide

end LocalLaw.Supplement
