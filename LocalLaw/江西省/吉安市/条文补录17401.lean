import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_66c67b599b06_47 : Rule :=
  ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_66c67b599b06_47 (e : Evidence) :
    applyRule check_66c67b599b06_47 e = result check_66c67b599b06_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66c67b599b06_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66c67b599b06_47.response = .yes :=
  triggered_iff check_66c67b599b06_47 e
example : tests check_66c67b599b06_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
