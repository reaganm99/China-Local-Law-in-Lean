import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第七条（节选）　每年十一月九日为本省消防日
地方活动日的日期和历法
-/
def observed_043552042f00_7 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_043552042f00_7 (b : Bool) (month day : Nat) :
    observed_043552042f00_7 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_043552042f00_7]
example : observed_043552042f00_7 false 11 9 = true := by decide
example : observed_043552042f00_7 true 11 9 = false := by decide
example : observed_043552042f00_7 false 12 9 = false := by decide

end LocalLaw.Supplement
