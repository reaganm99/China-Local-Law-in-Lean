import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十九条（节选）　每年八月八日为全民健身日
地方活动日的日期和历法
-/
def observed_e295a5e49ce0_29 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 8 ∧ day = 8)
theorem rule_e295a5e49ce0_29 (b : Bool) (month day : Nat) :
    observed_e295a5e49ce0_29 b month day = true ↔ b = false ∧ month = 8 ∧ day = 8 := by
  simp [observed_e295a5e49ce0_29]
example : observed_e295a5e49ce0_29 false 8 8 = true := by decide
example : observed_e295a5e49ce0_29 true 8 8 = false := by decide
example : observed_e295a5e49ce0_29 false 9 8 = false := by decide

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十三条（节选）　每年农历九月初九为老年节
地方活动日的日期和历法
-/
def observed_e3e16226b9ab_13 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = true ∧ month = 9 ∧ day = 9)
theorem rule_e3e16226b9ab_13 (b : Bool) (month day : Nat) :
    observed_e3e16226b9ab_13 b month day = true ↔ b = true ∧ month = 9 ∧ day = 9 := by
  simp [observed_e3e16226b9ab_13]
example : observed_e3e16226b9ab_13 true 9 9 = true := by decide
example : observed_e3e16226b9ab_13 false 9 9 = false := by decide
example : observed_e3e16226b9ab_13 true 10 9 = false := by decide

end LocalLaw.Supplement
