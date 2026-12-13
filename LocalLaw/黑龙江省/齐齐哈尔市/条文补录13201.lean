import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文节选
第十六条（节选）　违法建设被责令限期拆除、恢复原状，当事人逾期不履行，经催告仍不履行，其后果已经或者将危害交通安全、造成环境污染或者破坏自然资源的，违法建设治理机关可以代履行，或者委托没有利害关系的第三人代履行。
完整前件与可选分支
-/
def check_8245e507c89a_16 : Rule :=
  ⟨"违法建设被责令限期拆除、恢复原状，当事人逾期不履行，经催告仍不履行，其后果已经或者将危害交通安全、造成环境污染或者破坏自然资源的", "违法建设治理机关可以代履行，或者委托没有利害关系的第三人代履行", .option⟩
theorem rule_8245e507c89a_16 (e : Evidence) :
    applyRule check_8245e507c89a_16 e = result check_8245e507c89a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8245e507c89a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8245e507c89a_16.response = .yes :=
  triggered_iff check_8245e507c89a_16 e
example : tests check_8245e507c89a_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
