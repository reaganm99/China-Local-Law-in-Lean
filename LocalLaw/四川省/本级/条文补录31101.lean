import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第八条（节选）　每年11月为四川省消防宣传月
地方活动月的月份和历法
-/
def observed_f0d06874fe7c_8 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_f0d06874fe7c_8 (b : Bool) (month : Nat) :
    observed_f0d06874fe7c_8 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_f0d06874fe7c_8]
example : observed_f0d06874fe7c_8 false 11 = true := by decide
example : observed_f0d06874fe7c_8 true 11 = false := by decide
example : observed_f0d06874fe7c_8 false 12 = false := by decide

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十七条（节选）　每年3月为全省科普活动月
地方活动月的月份和历法
-/
def observed_25cf2ed37aa3_17 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 3)
theorem rule_25cf2ed37aa3_17 (b : Bool) (month : Nat) :
    observed_25cf2ed37aa3_17 b month = true ↔ b = false ∧ month = 3 := by
  simp [observed_25cf2ed37aa3_17]
example : observed_25cf2ed37aa3_17 false 3 = true := by decide
example : observed_25cf2ed37aa3_17 true 3 = false := by decide
example : observed_25cf2ed37aa3_17 false 4 = false := by decide

end LocalLaw.Supplement
