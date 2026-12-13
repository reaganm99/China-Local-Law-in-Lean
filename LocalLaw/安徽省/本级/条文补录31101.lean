import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第七条（节选）　每年的4月4日至10日为安徽省“爱鸟周”
按起止月日核对年度区间
-/
def annualPeriod_ef072dd92fd9_7 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 404 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 0) * 10000 + 410)
theorem rule_ef072dd92fd9_7 (sy y m d : Nat) :
    annualPeriod_ef072dd92fd9_7 sy y m d = true ↔
    sy * 10000 + 404 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 0) * 10000 + 410 := by
  simp [annualPeriod_ef072dd92fd9_7]
example : annualPeriod_ef072dd92fd9_7 2020 2020 4 4 = true := by decide
example : annualPeriod_ef072dd92fd9_7 2020 2020 4 10 = true := by decide
example : annualPeriod_ef072dd92fd9_7 2020 2019 12 31 = false := by decide
example : annualPeriod_ef072dd92fd9_7 2020 2021 1 1 = false := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十条（节选）　每年11月为本省消防安全宣传月
地方活动月的月份和历法
-/
def observed_797aea3f5e44_10 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_797aea3f5e44_10 (b : Bool) (month : Nat) :
    observed_797aea3f5e44_10 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_797aea3f5e44_10]
example : observed_797aea3f5e44_10 false 11 = true := by decide
example : observed_797aea3f5e44_10 true 11 = false := by decide
example : observed_797aea3f5e44_10 false 12 = false := by decide

end LocalLaw.Supplement
