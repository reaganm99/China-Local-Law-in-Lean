import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五十七条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的合法性、必要性、可行性等重大问题存在较大意见搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a4c7a87c16d3_57 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，因各方面对制定该地方性法规的合法性、必要性、可行性等重大问题存在较大意见搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_a4c7a87c16d3_57 (e : Evidence) :
    applyRule check_a4c7a87c16d3_57 e = result check_a4c7a87c16d3_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4c7a87c16d3_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4c7a87c16d3_57.response = .yes :=
  triggered_iff check_a4c7a87c16d3_57 e
example : tests check_a4c7a87c16d3_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
