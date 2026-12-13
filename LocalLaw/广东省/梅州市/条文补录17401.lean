import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第四十一条（节选）　单位和个人违反本条例规定，不服从人民政府发布的决定、命令，或者不配合人民政府、村（居）民委员会采取的应急处置措施的，由各级人民政府或者有关部门责令改正，并依法追究相应的法律责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4ea2c4fcaf04_41 : Rule :=
  ⟨"单位和个人违反本条例规定，不服从人民政府发布的决定、命令，或者不配合人民政府、村（居）民委员会采取的应急处置措施的", "由各级人民政府或者有关部门责令改正，并依法追究相应的法律责任", .assignment⟩
theorem rule_4ea2c4fcaf04_41 (e : Evidence) :
    applyRule check_4ea2c4fcaf04_41 e = result check_4ea2c4fcaf04_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ea2c4fcaf04_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ea2c4fcaf04_41.response = .yes :=
  triggered_iff check_4ea2c4fcaf04_41 e
example : tests check_4ea2c4fcaf04_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
