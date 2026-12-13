import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第八条（节选）　每年十一月九日为本省消防宣传日
地方活动日的日期和历法
-/
def observed_355d2b53d59e_8 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_355d2b53d59e_8 (b : Bool) (month day : Nat) :
    observed_355d2b53d59e_8 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_355d2b53d59e_8]
example : observed_355d2b53d59e_8 false 11 9 = true := by decide
example : observed_355d2b53d59e_8 true 11 9 = false := by decide
example : observed_355d2b53d59e_8 false 12 9 = false := by decide

end LocalLaw.Supplement
