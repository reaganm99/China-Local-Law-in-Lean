import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十条（节选）　由于天气原因需要提前供热或者延期停热的，由市、县(市、区)人民政府决定，并对因此产生的费用给予相应补贴。
完整前件与指定办理分支
-/
def check_8bd86154a2e1_20 : Rule :=
  ⟨"由于天气原因需要提前供热或者延期停热的", "由市、县(市、区)人民政府决定，并对因此产生的费用给予相应补贴", .assignment⟩
theorem rule_8bd86154a2e1_20 (e : Evidence) :
    applyRule check_8bd86154a2e1_20 e = result check_8bd86154a2e1_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8bd86154a2e1_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8bd86154a2e1_20.response = .yes :=
  triggered_iff check_8bd86154a2e1_20 e
example : tests check_8bd86154a2e1_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
