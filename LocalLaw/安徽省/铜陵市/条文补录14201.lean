import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十九条（节选）　有关部门和单位在生活垃圾分类管理工作中不履行、不正确履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员或者其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_31ab88d00845_39 : Rule :=
  ⟨"有关部门和单位在生活垃圾分类管理工作中不履行、不正确履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对直接负责的主管人员或者其他直接责任人员依法处理", .assignment⟩
theorem rule_31ab88d00845_39 (e : Evidence) :
    applyRule check_31ab88d00845_39 e = result check_31ab88d00845_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31ab88d00845_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31ab88d00845_39.response = .yes :=
  triggered_iff check_31ab88d00845_39 e
example : tests check_31ab88d00845_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
