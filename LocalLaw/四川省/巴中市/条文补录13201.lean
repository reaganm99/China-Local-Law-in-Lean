import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十七条（节选）　本市行政区域内各级人民政府及其有关部门违反本条例规定，不履行或者不正确履行乡村清洁管理职责的，由有权机关对负有责任的主管人员和其他责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_d3b3ec594ca7_37 : Rule :=
  ⟨"本市行政区域内各级人民政府及其有关部门违反本条例规定，不履行或者不正确履行乡村清洁管理职责的", "由有权机关对负有责任的主管人员和其他责任人员依法给予处理", .assignment⟩
theorem rule_d3b3ec594ca7_37 (e : Evidence) :
    applyRule check_d3b3ec594ca7_37 e = result check_d3b3ec594ca7_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3b3ec594ca7_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3b3ec594ca7_37.response = .yes :=
  triggered_iff check_d3b3ec594ca7_37 e
example : tests check_d3b3ec594ca7_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
