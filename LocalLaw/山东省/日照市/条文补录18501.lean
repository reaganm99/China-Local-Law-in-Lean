import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三十五条（节选）　住宅小区建筑区划内的车位、车库应当首先满足业主、物业使用人需要，业主、物业使用人要求承租、购买尚未处置的车位、车库的，建设单位不得以只售不租或者只租不售为由拒绝出租、出售。
按条内指引核对完整前件与禁止分支
-/
def check_59751a7ced43_35 : Rule :=
  ⟨"住宅小区建筑区划内的车位、车库应当首先满足业主、物业使用人需要，业主、物业使用人要求承租、购买尚未处置的车位、车库的", "建设单位不得以只售不租或者只租不售为由拒绝出租、出售", .ban⟩
theorem rule_59751a7ced43_35 (e : Evidence) :
    applyRule check_59751a7ced43_35 e = result check_59751a7ced43_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59751a7ced43_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59751a7ced43_35.response = .yes :=
  triggered_iff check_59751a7ced43_35 e
example : tests check_59751a7ced43_35 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
