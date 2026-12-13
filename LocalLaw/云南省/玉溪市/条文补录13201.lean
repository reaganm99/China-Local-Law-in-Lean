import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第三十三条（节选）　市人民政府对负有绿化管理职责的部门分工另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_841d63c6c2e1_33 : Rule :=
  ⟨"市人民政府对负有绿化管理职责的部门分工另有规定的", "从其规定", .referral⟩
theorem rule_841d63c6c2e1_33 (e : Evidence) :
    applyRule check_841d63c6c2e1_33 e = result check_841d63c6c2e1_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_841d63c6c2e1_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_841d63c6c2e1_33.response = .yes :=
  triggered_iff check_841d63c6c2e1_33 e
example : tests check_841d63c6c2e1_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
