import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，由主任会议向常务委员会报告，该法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c1a3abfdb4f8_43 : Rule :=
  ⟨"列入常务委员会会议审议的法规案，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的", "由主任会议向常务委员会报告，该法规案终止审议", .assignment⟩
theorem rule_c1a3abfdb4f8_43 (e : Evidence) :
    applyRule check_c1a3abfdb4f8_43 e = result check_c1a3abfdb4f8_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1a3abfdb4f8_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1a3abfdb4f8_43.response = .yes :=
  triggered_iff check_c1a3abfdb4f8_43 e
example : tests check_c1a3abfdb4f8_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
