import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第十四条（节选）　若有特殊情况需要调整立法规划和年度立法计划的，由常务委员会法制工作机构提出调整意见，报请主任会议决定。
完整前件与指定办理分支
-/
def check_6fd0924362eb_14 : Rule :=
  ⟨"若有特殊情况需要调整立法规划和年度立法计划的", "由常务委员会法制工作机构提出调整意见，报请主任会议决定", .assignment⟩
theorem rule_6fd0924362eb_14 (e : Evidence) :
    applyRule check_6fd0924362eb_14 e = result check_6fd0924362eb_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6fd0924362eb_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6fd0924362eb_14.response = .yes :=
  triggered_iff check_6fd0924362eb_14 e
example : tests check_6fd0924362eb_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十四条（节选）　法规修改的，应当由市人民代表大会常务委员会公布新的法规文本。
完整前件与应办分支
-/
def check_6fd0924362eb_54 : Rule :=
  ⟨"法规修改的", "应当由市人民代表大会常务委员会公布新的法规文本", .duty⟩
theorem rule_6fd0924362eb_54 (e : Evidence) :
    applyRule check_6fd0924362eb_54 e = result check_6fd0924362eb_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6fd0924362eb_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6fd0924362eb_54.response = .yes :=
  triggered_iff check_6fd0924362eb_54 e
example : tests check_6fd0924362eb_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
