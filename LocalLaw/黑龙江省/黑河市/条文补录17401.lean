import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十一条（节选）　常务委员会全体会议听取议案说明后，由分组会议、联组会议进行审议，并由有关的专门委员会进行审议、提出报告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b1cd00625b3f_21 : Rule :=
  ⟨"常务委员会全体会议听取议案说明后", "由分组会议、联组会议进行审议，并由有关的专门委员会进行审议、提出报告", .assignment⟩
theorem rule_b1cd00625b3f_21 (e : Evidence) :
    applyRule check_b1cd00625b3f_21 e = result check_b1cd00625b3f_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1cd00625b3f_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1cd00625b3f_21.response = .yes :=
  triggered_iff check_b1cd00625b3f_21 e
example : tests check_b1cd00625b3f_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
