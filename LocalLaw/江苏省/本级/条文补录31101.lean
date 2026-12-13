import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第八条（节选）　每年八月八日为本省全民健身日
地方活动日的日期和历法
-/
def observed_1e18a7c7c51a_8 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 8 ∧ day = 8)
theorem rule_1e18a7c7c51a_8 (b : Bool) (month day : Nat) :
    observed_1e18a7c7c51a_8 b month day = true ↔ b = false ∧ month = 8 ∧ day = 8 := by
  simp [observed_1e18a7c7c51a_8]
example : observed_1e18a7c7c51a_8 false 8 8 = true := by decide
example : observed_1e18a7c7c51a_8 true 8 8 = false := by decide
example : observed_1e18a7c7c51a_8 false 9 8 = false := by decide

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第八条（节选）　每年11月为本省消防安全月
地方活动月的月份和历法
-/
def observed_01a9c73ee46d_8 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_01a9c73ee46d_8 (b : Bool) (month : Nat) :
    observed_01a9c73ee46d_8 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_01a9c73ee46d_8]
example : observed_01a9c73ee46d_8 false 11 = true := by decide
example : observed_01a9c73ee46d_8 true 11 = false := by decide
example : observed_01a9c73ee46d_8 false 12 = false := by decide

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十一条（节选）　每年农历九月初九为老年节
地方活动日的日期和历法
-/
def observed_a0eebf2a4b94_11 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = true ∧ month = 9 ∧ day = 9)
theorem rule_a0eebf2a4b94_11 (b : Bool) (month day : Nat) :
    observed_a0eebf2a4b94_11 b month day = true ↔ b = true ∧ month = 9 ∧ day = 9 := by
  simp [observed_a0eebf2a4b94_11]
example : observed_a0eebf2a4b94_11 true 9 9 = true := by decide
example : observed_a0eebf2a4b94_11 false 9 9 = false := by decide
example : observed_a0eebf2a4b94_11 true 10 9 = false := by decide

end LocalLaw.Supplement
