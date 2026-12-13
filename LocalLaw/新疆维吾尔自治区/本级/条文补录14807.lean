import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十一条（节选）　高速公路需要进行养护作业的，养护单位应当选择车流量较小的时段实施，避开交通高峰时段。
完整前件与应办分支
-/
def check_da3c012ad40b_21 : Rule :=
  ⟨"高速公路需要进行养护作业的", "养护单位应当选择车流量较小的时段实施，避开交通高峰时段", .duty⟩
theorem rule_da3c012ad40b_21 (e : Evidence) :
    applyRule check_da3c012ad40b_21 e = result check_da3c012ad40b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da3c012ad40b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da3c012ad40b_21.response = .yes :=
  triggered_iff check_da3c012ad40b_21 e
example : tests check_da3c012ad40b_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
