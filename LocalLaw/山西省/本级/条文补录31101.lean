import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第五条（节选）　每年9月5日"中华慈善日"所在周为"山西慈善宣传周"
指定日期所在周的归属
-/
def eventWeek_62dfd32adbe0_5 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 9 5)
theorem rule_62dfd32adbe0_5 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_62dfd32adbe0_5 y w n = true ↔ y = true ∧ n = w 9 5 := by simp [eventWeek_62dfd32adbe0_5]
example : eventWeek_62dfd32adbe0_5 true (fun a b => a * 100 + b) 905 = true := rfl
example : eventWeek_62dfd32adbe0_5 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_62dfd32adbe0_5 true (fun _ _ => 10) 11 = false := rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第十一条（节选）　每年十一月为本省消防安全月
地方活动月的月份和历法
-/
def observed_926a84e4ae54_11 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = false ∧ month = 11)
theorem rule_926a84e4ae54_11 (b : Bool) (month : Nat) :
    observed_926a84e4ae54_11 b month = true ↔ b = false ∧ month = 11 := by
  simp [observed_926a84e4ae54_11]
example : observed_926a84e4ae54_11 false 11 = true := by decide
example : observed_926a84e4ae54_11 true 11 = false := by decide
example : observed_926a84e4ae54_11 false 12 = false := by decide

end LocalLaw.Supplement
