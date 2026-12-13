import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第三十七条（节选）　违反本办法第二十九条规定的，由停车场经营者予以劝阻；
分句明示条件·完整前件与指定办理分支
-/
def check_c885bab9d078_37 : Rule :=
  ⟨"违反本办法第二十九条规定的", "由停车场经营者予以劝阻", .assignment⟩
theorem rule_c885bab9d078_37 (e : Evidence) :
    applyRule check_c885bab9d078_37 e = result check_c885bab9d078_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c885bab9d078_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c885bab9d078_37.response = .yes :=
  triggered_iff check_c885bab9d078_37 e
example : tests check_c885bab9d078_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
