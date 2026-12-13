import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十一条（节选）　每年11月9日为自治区消防安全宣传活动日
地方活动日的日期和历法
-/
def observed_a62c00e7ea04_11 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_a62c00e7ea04_11 (b : Bool) (month day : Nat) :
    observed_a62c00e7ea04_11 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_a62c00e7ea04_11]
example : observed_a62c00e7ea04_11 false 11 9 = true := by decide
example : observed_a62c00e7ea04_11 true 11 9 = false := by decide
example : observed_a62c00e7ea04_11 false 12 9 = false := by decide

end LocalLaw.Supplement
