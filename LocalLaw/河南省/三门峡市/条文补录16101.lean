import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第四十五条（节选）　违反本条例第二十六条规定，无证（照）或者证照不齐建设经营加油站（点）的，由商务部门会同公安、城市管理等部门取缔并拆除。
分句明示条件·完整前件与指定办理分支
-/
def check_6706978b09b5_45 : Rule :=
  ⟨"违反本条例第二十六条规定，无证（照）或者证照不齐建设经营加油站（点）的", "由商务部门会同公安、城市管理等部门取缔并拆除", .assignment⟩
theorem rule_6706978b09b5_45 (e : Evidence) :
    applyRule check_6706978b09b5_45 e = result check_6706978b09b5_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6706978b09b5_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6706978b09b5_45.response = .yes :=
  triggered_iff check_6706978b09b5_45 e
example : tests check_6706978b09b5_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
