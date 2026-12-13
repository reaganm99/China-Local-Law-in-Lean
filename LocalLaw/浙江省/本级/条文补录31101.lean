import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第三十五条（节选）　每年农历九月初九（重阳节）为浙江省老人节
地方活动日的日期和历法
-/
def observed_a606f180ae58_35 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = true ∧ month = 9 ∧ day = 9)
theorem rule_a606f180ae58_35 (b : Bool) (month day : Nat) :
    observed_a606f180ae58_35 b month day = true ↔ b = true ∧ month = 9 ∧ day = 9 := by
  simp [observed_a606f180ae58_35]
example : observed_a606f180ae58_35 true 9 9 = true := by decide
example : observed_a606f180ae58_35 false 9 9 = false := by decide
example : observed_a606f180ae58_35 true 10 9 = false := by decide

end LocalLaw.Supplement
