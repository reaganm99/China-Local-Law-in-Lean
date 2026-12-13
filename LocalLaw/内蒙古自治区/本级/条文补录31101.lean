import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第九条（节选）　每年4月为全区消防安全宣传月
地方活动月的月份和历法
-/
def observed_f1006d1b24f5_9 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 4)
theorem rule_f1006d1b24f5_9 (b : Bool) (month : Nat) :
    observed_f1006d1b24f5_9 b month = true ↔ b = false ∧ month = 4 := by
  simp [observed_f1006d1b24f5_9]
example : observed_f1006d1b24f5_9 false 4 = true := by decide
example : observed_f1006d1b24f5_9 true 4 = false := by decide
example : observed_f1006d1b24f5_9 false 5 = false := by decide

end LocalLaw.Supplement
