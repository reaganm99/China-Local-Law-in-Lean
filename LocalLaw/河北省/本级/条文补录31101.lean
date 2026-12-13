import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第九条（节选）　每年11月为全省消防宣传月
地方活动月的月份和历法
-/
def observed_7f6d626aee9b_9 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_7f6d626aee9b_9 (b : Bool) (month : Nat) :
    observed_7f6d626aee9b_9 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_7f6d626aee9b_9]
example : observed_7f6d626aee9b_9 false 11 = true := by decide
example : observed_7f6d626aee9b_9 true 11 = false := by decide
example : observed_7f6d626aee9b_9 false 12 = false := by decide

end LocalLaw.Supplement
