import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第三十八条（节选）　公民、法人或者其他组织认为城市管理综合执法行为侵犯其合法权益的，有权依法申请行政复议或者提起行政诉讼。
完整前件与行权分支
-/
def check_8915c30b0427_38 : Rule :=
  ⟨"公民、法人或者其他组织认为城市管理综合执法行为侵犯其合法权益的", "有权依法申请行政复议或者提起行政诉讼", .right⟩
theorem rule_8915c30b0427_38 (e : Evidence) :
    applyRule check_8915c30b0427_38 e = result check_8915c30b0427_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8915c30b0427_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8915c30b0427_38.response = .yes :=
  triggered_iff check_8915c30b0427_38 e
example : tests check_8915c30b0427_38 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
