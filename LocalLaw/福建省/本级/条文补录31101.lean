import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第二十三条（节选）　每年1月1日至12月31日为个人账户的一个结息年度
按起止月日核对年度区间
-/
def annualPeriod_ba140424a521_23 (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + 101 ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + 0) * 10000 + 1231)
theorem rule_ba140424a521_23 (sy y m d : Nat) :
    annualPeriod_ba140424a521_23 sy y m d = true ↔
    sy * 10000 + 101 ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + 0) * 10000 + 1231 := by
  simp [annualPeriod_ba140424a521_23]
example : annualPeriod_ba140424a521_23 2020 2020 1 1 = true := by decide
example : annualPeriod_ba140424a521_23 2020 2020 12 31 = true := by decide
example : annualPeriod_ba140424a521_23 2020 2019 12 31 = false := by decide
example : annualPeriod_ba140424a521_23 2020 2021 1 1 = false := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第九条（节选）　每年11月为全省消防宣传月
地方活动月的月份和历法
-/
def observed_ef8e53219b83_9 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_ef8e53219b83_9 (b : Bool) (month : Nat) :
    observed_ef8e53219b83_9 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_ef8e53219b83_9]
example : observed_ef8e53219b83_9 false 11 = true := by decide
example : observed_ef8e53219b83_9 true 11 = false := by decide
example : observed_ef8e53219b83_9 false 12 = false := by decide

end LocalLaw.Supplement
