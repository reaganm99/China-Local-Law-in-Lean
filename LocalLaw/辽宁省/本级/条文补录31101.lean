import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第七条（节选）　每年十一月为全省消防安全宣传月
地方活动月的月份和历法
-/
def observed_7de84bb45287_7 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_7de84bb45287_7 (b : Bool) (month : Nat) :
    observed_7de84bb45287_7 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_7de84bb45287_7]
example : observed_7de84bb45287_7 false 11 = true := by decide
example : observed_7de84bb45287_7 true 11 = false := by decide
example : observed_7de84bb45287_7 false 12 = false := by decide

end LocalLaw.Supplement
