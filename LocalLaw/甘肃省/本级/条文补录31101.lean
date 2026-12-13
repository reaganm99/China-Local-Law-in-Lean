import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第八条（节选）　每年10月22日世界传统医药日同时为甘肃省中医药宣传日
地方活动日的日期和历法
-/
def observed_67c369af68a3_8 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 10 ∧ day = 22)
theorem rule_67c369af68a3_8 (b : Bool) (month day : Nat) :
    observed_67c369af68a3_8 b month day = true ↔ b = false ∧ month = 10 ∧ day = 22 := by
  simp [observed_67c369af68a3_8]
example : observed_67c369af68a3_8 false 10 22 = true := by decide
example : observed_67c369af68a3_8 true 10 22 = false := by decide
example : observed_67c369af68a3_8 false 11 22 = false := by decide

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第九条（节选）　每年4月23日世界读书日所在的周为“书香陇原·阅读周”
指定日期所在周的归属
-/
def eventWeek_096982c4a34c_9 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 4 23)
theorem rule_096982c4a34c_9 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_096982c4a34c_9 y w n = true ↔ y = true ∧ n = w 4 23 := by simp [eventWeek_096982c4a34c_9]
example : eventWeek_096982c4a34c_9 true (fun a b => a * 100 + b) 423 = true := rfl
example : eventWeek_096982c4a34c_9 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_096982c4a34c_9 true (fun _ _ => 10) 11 = false := rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十六条（节选）　每年三月十二日为植树节
地方活动日的日期和历法
-/
def observed_f705b04fed9c_36 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 3 ∧ day = 12)
theorem rule_f705b04fed9c_36 (b : Bool) (month day : Nat) :
    observed_f705b04fed9c_36 b month day = true ↔ b = false ∧ month = 3 ∧ day = 12 := by
  simp [observed_f705b04fed9c_36]
example : observed_f705b04fed9c_36 false 3 12 = true := by decide
example : observed_f705b04fed9c_36 true 3 12 = false := by decide
example : observed_f705b04fed9c_36 false 4 12 = false := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第九条（节选）　每年11月9日为本省消防安全宣传日
地方活动日的日期和历法
-/
def observed_94c68ecf1065_9 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_94c68ecf1065_9 (b : Bool) (month day : Nat) :
    observed_94c68ecf1065_9 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_94c68ecf1065_9]
example : observed_94c68ecf1065_9 false 11 9 = true := by decide
example : observed_94c68ecf1065_9 true 11 9 = false := by decide
example : observed_94c68ecf1065_9 false 12 9 = false := by decide

end LocalLaw.Supplement
