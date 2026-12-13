import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十四条（节选）　有关单位和个人认为红色文化遗存应当列入保护名录的，可以向红色文化遗存所在地的文物行政主管部门提出认定申请，并提供相关依据。
按条内指引核对完整前件与可选分支
-/
def check_279066df337a_14 : Rule :=
  ⟨"有关单位和个人认为红色文化遗存应当列入保护名录的", "可以向红色文化遗存所在地的文物行政主管部门提出认定申请，并提供相关依据", .option⟩
theorem rule_279066df337a_14 (e : Evidence) :
    applyRule check_279066df337a_14 e = result check_279066df337a_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_279066df337a_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_279066df337a_14.response = .yes :=
  triggered_iff check_279066df337a_14 e
example : tests check_279066df337a_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
