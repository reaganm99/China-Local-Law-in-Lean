import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十五条（节选）　立法规划、立法计划在执行过程中需要作适当调整的，由市人民代表大会常务委员会法制工作委员会根据市人民代表大会有关的专门委员会、常务委员会工作机构和有关方面的建议进行调查研究，提出调整方案，并征求自治区人民代表大会常务委员会的意见后，提请主任会议研究通过。
分句明示条件·完整前件与指定办理分支
-/
def check_ad4a4313dbf9_15 : Rule :=
  ⟨"立法规划、立法计划在执行过程中需要作适当调整的", "由市人民代表大会常务委员会法制工作委员会根据市人民代表大会有关的专门委员会、常务委员会工作机构和有关方面的建议进行调查研究，提出调整方案，并征求自治区人民代表大会常务委员会的意见后，提请主任会议研究通过", .assignment⟩
theorem rule_ad4a4313dbf9_15 (e : Evidence) :
    applyRule check_ad4a4313dbf9_15 e = result check_ad4a4313dbf9_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad4a4313dbf9_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad4a4313dbf9_15.response = .yes :=
  triggered_iff check_ad4a4313dbf9_15 e
example : tests check_ad4a4313dbf9_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
