import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十条（节选）　每年4月23日所在的周为"宁夏读书周"
指定日期所在周的归属
-/
def eventWeek_3627bc34ca93_20 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 4 23)
theorem rule_3627bc34ca93_20 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_3627bc34ca93_20 y w n = true ↔ y = true ∧ n = w 4 23 := by simp [eventWeek_3627bc34ca93_20]
example : eventWeek_3627bc34ca93_20 true (fun a b => a * 100 + b) 423 = true := rfl
example : eventWeek_3627bc34ca93_20 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_3627bc34ca93_20 true (fun _ _ => 10) 11 = false := rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第四条（节选）　每年11月9日为自治区消防宣传日
地方活动日的日期和历法
-/
def observed_c603a37ff111_4 (lunar : Bool) (month day : Nat) : Bool :=
  decide (lunar = false ∧ month = 11 ∧ day = 9)
theorem rule_c603a37ff111_4 (b : Bool) (month day : Nat) :
    observed_c603a37ff111_4 b month day = true ↔ b = false ∧ month = 11 ∧ day = 9 := by
  simp [observed_c603a37ff111_4]
example : observed_c603a37ff111_4 false 11 9 = true := by decide
example : observed_c603a37ff111_4 true 11 9 = false := by decide
example : observed_c603a37ff111_4 false 12 9 = false := by decide

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第九条（节选）　每年农历九月为自治区敬老月
地方活动月的月份和历法
-/
def observed_3a8c87355fcf_9 (lunar : Bool) (month : Nat) : Bool :=
  decide (lunar = true ∧ month = 9)
theorem rule_3a8c87355fcf_9 (b : Bool) (month : Nat) :
    observed_3a8c87355fcf_9 b month = true ↔ b = true ∧ month = 9 := by
  simp [observed_3a8c87355fcf_9]
example : observed_3a8c87355fcf_9 true 9 = true := by decide
example : observed_3a8c87355fcf_9 false 9 = false := by decide
example : observed_3a8c87355fcf_9 true 10 = false := by decide

end LocalLaw.Supplement
