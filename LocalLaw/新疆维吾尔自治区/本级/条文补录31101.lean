import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第八条（节选）　每年11月9日为消防日
地方活动日的日期和历法
-/
def observed_a2e0db76f97d_8 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_a2e0db76f97d_8 (b : Bool) (month day : Nat) :
    observed_a2e0db76f97d_8 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_a2e0db76f97d_8]
example : observed_a2e0db76f97d_8 false 11 9 = true := by decide
example : observed_a2e0db76f97d_8 true 11 9 = false := by decide
example : observed_a2e0db76f97d_8 false 12 9 = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第十条（节选）　每年6月为自治区全民禁毒宣传月
地方活动月的月份和历法
-/
def observed_2931ddd6b3a4_10 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 6)
theorem rule_2931ddd6b3a4_10 (b : Bool) (month : Nat) :
    observed_2931ddd6b3a4_10 b month = true ↔ b = false ∧ month = 6 := by
  simp [observed_2931ddd6b3a4_10]
example : observed_2931ddd6b3a4_10 false 6 = true := by decide
example : observed_2931ddd6b3a4_10 true 6 = false := by decide
example : observed_2931ddd6b3a4_10 false 7 = false := by decide

end LocalLaw.Supplement
