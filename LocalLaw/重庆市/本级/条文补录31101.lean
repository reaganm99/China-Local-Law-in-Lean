import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十三条（节选）　每年农历九月初九为本市敬老日
地方活动日的日期和历法
-/
def observed_829fc067c267_13 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = true ∧ month = 9 ∧ day = 9)
theorem rule_829fc067c267_13 (b : Bool) (month day : Nat) :
    observed_829fc067c267_13 b month day = true ↔ b = true ∧ month = 9 ∧ day = 9 := by
  simp [observed_829fc067c267_13]
example : observed_829fc067c267_13 true 9 9 = true := by decide
example : observed_829fc067c267_13 false 9 9 = false := by decide
example : observed_829fc067c267_13 true 10 9 = false := by decide

end LocalLaw.Supplement
