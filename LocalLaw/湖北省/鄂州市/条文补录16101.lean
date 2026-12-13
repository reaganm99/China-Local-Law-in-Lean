import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十九条（节选）　经检验确认的，由农业农村主管部门监督动物无害化处理机构实施无害化处理。
分句明示条件·完整前件与指定办理分支
-/
def check_ed78a2cbabdc_29 : Rule :=
  ⟨"经检验确认的", "由农业农村主管部门监督动物无害化处理机构实施无害化处理", .assignment⟩
theorem rule_ed78a2cbabdc_29 (e : Evidence) :
    applyRule check_ed78a2cbabdc_29 e = result check_ed78a2cbabdc_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed78a2cbabdc_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed78a2cbabdc_29.response = .yes :=
  triggered_iff check_ed78a2cbabdc_29 e
example : tests check_ed78a2cbabdc_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
