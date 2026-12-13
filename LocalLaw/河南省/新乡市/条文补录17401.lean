import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十二条（节选）　实行物业管理的，由物业服务企业负责；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bb090d543ca6_22 : Rule :=
  ⟨"实行物业管理的", "由物业服务企业负责", .assignment⟩
theorem rule_bb090d543ca6_22 (e : Evidence) :
    applyRule check_bb090d543ca6_22 e = result check_bb090d543ca6_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb090d543ca6_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb090d543ca6_22.response = .yes :=
  triggered_iff check_bb090d543ca6_22 e
example : tests check_bb090d543ca6_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第十七条（节选）　供用热合同另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_31d9dd2d0ee7_17 : Rule :=
  ⟨"供用热合同另有约定的", "从其约定", .referral⟩
theorem rule_31d9dd2d0ee7_17 (e : Evidence) :
    applyRule check_31d9dd2d0ee7_17 e = result check_31d9dd2d0ee7_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31d9dd2d0ee7_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31d9dd2d0ee7_17.response = .yes :=
  triggered_iff check_31d9dd2d0ee7_17 e
example : tests check_31d9dd2d0ee7_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
