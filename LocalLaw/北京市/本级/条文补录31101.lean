import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第九条（节选）　每年农历九月初九重阳节为本市敬老日
地方活动日的日期和历法
-/
def observed_e5aafec255f5_9 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = true ∧ month = 9 ∧ day = 9)
theorem rule_e5aafec255f5_9 (b : Bool) (month day : Nat) :
    observed_e5aafec255f5_9 b month day = true ↔ b = true ∧ month = 9 ∧ day = 9 := by
  simp [observed_e5aafec255f5_9]
example : observed_e5aafec255f5_9 true 9 9 = true := by decide
example : observed_e5aafec255f5_9 false 9 9 = false := by decide
example : observed_e5aafec255f5_9 true 10 9 = false := by decide

end LocalLaw.Supplement
