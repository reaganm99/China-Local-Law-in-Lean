import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第八条（节选）　每年9月5日"中华慈善日"所在周为"陕西慈善周"
指定日期所在周的归属
-/
def eventWeek_ede803ddb212_8 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 9 5)
theorem rule_ede803ddb212_8 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_ede803ddb212_8 y w n = true ↔ y = true ∧ n = w 9 5 := by simp [eventWeek_ede803ddb212_8]
example : eventWeek_ede803ddb212_8 true (fun a b => a * 100 + b) 905 = true := rfl
example : eventWeek_ede803ddb212_8 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_ede803ddb212_8 true (fun _ _ => 10) 11 = false := rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第八条（节选）　每年3月5日所在周为全省志愿服务活动宣传周
指定日期所在周的归属
-/
def eventWeek_9a8640773da2_8 (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf 3 5)
theorem rule_9a8640773da2_8 (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_9a8640773da2_8 y w n = true ↔ y = true ∧ n = w 3 5 := by simp [eventWeek_9a8640773da2_8]
example : eventWeek_9a8640773da2_8 true (fun a b => a * 100 + b) 305 = true := rfl
example : eventWeek_9a8640773da2_8 false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_9a8640773da2_8 true (fun _ _ => 10) 11 = false := rfl

end LocalLaw.Supplement
