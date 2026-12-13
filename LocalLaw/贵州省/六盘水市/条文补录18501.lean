import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十八条（节选）　向常务委员会提出的法规案，提案人应当在常务委员会会议举行的三十日前，将法规案提交常务委员会，未在三十日前提交的，不列入该次常务委员会会议议程。
按条内指引核对完整前件与排除分支
-/
def check_d653614b330a_28 : Rule :=
  ⟨"向常务委员会提出的法规案，提案人应当在常务委员会会议举行的三十日前，将法规案提交常务委员会，未在三十日前提交的", "不列入该次常务委员会会议议程", .exclusion⟩
theorem rule_d653614b330a_28 (e : Evidence) :
    applyRule check_d653614b330a_28 e = result check_d653614b330a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d653614b330a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d653614b330a_28.response = .yes :=
  triggered_iff check_d653614b330a_28 e
example : tests check_d653614b330a_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
