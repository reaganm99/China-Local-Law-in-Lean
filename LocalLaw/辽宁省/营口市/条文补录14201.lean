import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十九条（节选）　负有辽河老街历史文化街区保护职责的行政机关及其工作人员不履行法定职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_02d0249ae2b0_39 : Rule :=
  ⟨"负有辽河老街历史文化街区保护职责的行政机关及其工作人员不履行法定职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "由主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_02d0249ae2b0_39 (e : Evidence) :
    applyRule check_02d0249ae2b0_39 e = result check_02d0249ae2b0_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_02d0249ae2b0_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_02d0249ae2b0_39.response = .yes :=
  triggered_iff check_02d0249ae2b0_39 e
example : tests check_02d0249ae2b0_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
