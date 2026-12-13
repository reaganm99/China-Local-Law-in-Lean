import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十三条（节选）　主任会议作出交受质询机关答复的决定以后，提案人要求撤回的，由主任会议决定是否允许撤回。
按条内指引核对完整前件与指定办理分支
-/
def check_f515d6b96ae2_33 : Rule :=
  ⟨"主任会议作出交受质询机关答复的决定以后，提案人要求撤回的", "由主任会议决定是否允许撤回", .assignment⟩
theorem rule_f515d6b96ae2_33 (e : Evidence) :
    applyRule check_f515d6b96ae2_33 e = result check_f515d6b96ae2_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f515d6b96ae2_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f515d6b96ae2_33.response = .yes :=
  triggered_iff check_f515d6b96ae2_33 e
example : tests check_f515d6b96ae2_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
