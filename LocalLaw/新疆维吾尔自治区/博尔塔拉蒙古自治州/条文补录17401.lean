import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十八条（节选）　违反本条例规定，擅自移动隔离设施、地理标志、保护标志、警示标志以及界标、标牌、界桩的，由有关主管部门责令改正，处三百元以上二千元以下罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_eb6ce32262eb_38 : Rule :=
  ⟨"违反本条例规定，擅自移动隔离设施、地理标志、保护标志、警示标志以及界标、标牌、界桩的", "由有关主管部门责令改正，处三百元以上二千元以下罚款", .assignment⟩
theorem rule_eb6ce32262eb_38 (e : Evidence) :
    applyRule check_eb6ce32262eb_38 e = result check_eb6ce32262eb_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb6ce32262eb_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb6ce32262eb_38.response = .yes :=
  triggered_iff check_eb6ce32262eb_38 e
example : tests check_eb6ce32262eb_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
