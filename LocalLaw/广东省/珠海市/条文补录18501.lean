import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十四条（节选）　法律、法规规定或者当事人约定应当经公证机关公证的，申请房地产登记时，申请人应当提供公证文书。
按条内指引核对完整前件与应办分支
-/
def check_449cd5692bdf_14 : Rule :=
  ⟨"法律、法规规定或者当事人约定应当经公证机关公证的，申请房地产登记时", "申请人应当提供公证文书", .duty⟩
theorem rule_449cd5692bdf_14 (e : Evidence) :
    applyRule check_449cd5692bdf_14 e = result check_449cd5692bdf_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_449cd5692bdf_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_449cd5692bdf_14.response = .yes :=
  triggered_iff check_449cd5692bdf_14 e
example : tests check_449cd5692bdf_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
