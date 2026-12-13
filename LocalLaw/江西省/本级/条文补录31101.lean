import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十条（节选）　每年的４月１日至７日为江西省爱鸟周
按起止月日核对年度区间
-/
def annualPeriod_ef334dbfde52_10 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 401 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 0) * 10000 + 407)
theorem rule_ef334dbfde52_10 (sy y m d : Nat) :
    annualPeriod_ef334dbfde52_10 sy y m d = true ↔
    sy * 10000 + 401 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 0) * 10000 + 407 := by
  simp [annualPeriod_ef334dbfde52_10]
example : annualPeriod_ef334dbfde52_10 2020 2020 4 1 = true := by decide
example : annualPeriod_ef334dbfde52_10 2020 2020 4 7 = true := by decide
example : annualPeriod_ef334dbfde52_10 2020 2019 12 31 = false := by decide
example : annualPeriod_ef334dbfde52_10 2020 2021 1 1 = false := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十一条（节选）　每年11月9日为本省消防日
地方活动日的日期和历法
-/
def observed_af7a4912421b_11 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_af7a4912421b_11 (b : Bool) (month day : Nat) :
    observed_af7a4912421b_11 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_af7a4912421b_11]
example : observed_af7a4912421b_11 false 11 9 = true := by decide
example : observed_af7a4912421b_11 true 11 9 = false := by decide
example : observed_af7a4912421b_11 false 12 9 = false := by decide

end LocalLaw.Supplement
